import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../connection/connection_registry.dart';
import '../../database/app_database.dart';
import '../../database/download_collection_operations.dart';
import '../../database/download_operations.dart';
import '../../i18n/strings.g.dart';
import '../../profiles/active_profile_binder.dart';
import '../../profiles/active_profile_provider.dart';
import '../../profiles/plex_home_service.dart';
import '../../profiles/profile.dart';
import '../../profiles/profile_connection_cleanup.dart';
import '../../profiles/profile_connection_registry.dart';
import '../../profiles/profile_registry.dart';
import '../../providers/account_preferences_controller.dart';
import '../../providers/companion_remote_provider.dart';
import '../../providers/download_provider.dart';
import '../../providers/discover_provider.dart';
import '../../providers/hidden_libraries_provider.dart';
import '../../providers/multi_server_provider.dart';
import '../../providers/playback_state_provider.dart';
import '../../services/multi_server_manager.dart';
import '../../services/storage_service.dart';
import '../../services/kids_profile_service.dart';
import '../../services/profile_appearance_service.dart';
import '../../services/settings_service.dart';
import '../../services/system_shelf_service.dart';
import '../../utils/app_logger.dart';
import '../../utils/dialogs.dart';
import '../../utils/global_key_utils.dart';
import '../../utils/error_dialog.dart';
import '../auth_screen.dart';
import 'parent_access.dart';

/// The collaborators every teardown flow needs, snapshotted from [context]
/// BEFORE the first await so no flow touches `context.read` mid-teardown.
class SessionTeardownScope {
  final ActiveProfileProvider active;
  final ActiveProfileBinder binder;
  final PlexHomeService plexHome;
  final ProfileRegistry profileRegistry;
  final ProfileConnectionRegistry profileConnections;
  final ConnectionRegistry connections;
  final MultiServerProvider multiServer;
  final HiddenLibrariesProvider? hiddenLibraries;
  final DiscoverProvider? discover;
  final DownloadProvider downloads;
  final AppDatabase database;
  final StorageService storage;
  final NavigatorState navigator;
  final SystemShelfService shelf;

  MultiServerManager get serverManager => multiServer.serverManager;

  ProfileConnectionCleanup get cleanup => ProfileConnectionCleanup(
    profileConnections: profileConnections,
    connections: connections,
    storage: storage,
    serverManager: serverManager,
  );

  SessionTeardownScope.of(BuildContext context)
    : active = context.read<ActiveProfileProvider>(),
      binder = context.read<ActiveProfileBinder>(),
      plexHome = context.read<PlexHomeService>(),
      profileRegistry = context.read<ProfileRegistry>(),
      profileConnections = context.read<ProfileConnectionRegistry>(),
      connections = context.read<ConnectionRegistry>(),
      multiServer = context.read<MultiServerProvider>(),
      hiddenLibraries = context.read<HiddenLibrariesProvider?>(),
      discover = context.read<DiscoverProvider?>(),
      downloads = context.read<DownloadProvider>(),
      database = context.read<AppDatabase>(),
      storage = context.read<StorageService>(),
      shelf = SystemShelfService(),
      navigator = Navigator.of(context, rootNavigator: true);
}

/// Decide where the session lands after any profile/connection removal and
/// apply it. Mirrors the boot guard: no connections, or connections but no
/// resolvable profile, routes to [AuthScreen]; otherwise the active profile
/// is kept (optionally rebound) or the next non-PIN-protected profile is
/// activated so the picker can force an explicit, PIN-checked choice when
/// only protected profiles remain.
///
/// Returns true when it navigated to [AuthScreen] — the caller must stop
/// touching its own UI in that case.
Future<bool> settleSessionAfterRemoval(
  SessionTeardownScope scope, {
  bool rebindIfActiveKept = false,
  String? endedShelfOwner,
}) async {
  final result = await scope.cleanup.resolvePostRemovalState(
    profileRegistry: scope.profileRegistry,
    plexHomeUsers: scope.plexHome.current,
  );

  if (result.route == PostRemovalRoute.signedOut) {
    await scope.active.clearActiveProfile();
    await scope.binder.rebindActive();
    if (scope.navigator.mounted) {
      unawaited(
        scope.navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const AuthScreen()), (_) => false),
      );
    }
    return true;
  }

  final activeId = scope.storage.getActiveProfileId();
  final activeStillExists = activeId != null && result.profiles.any((p) => p.id == activeId);
  if (activeStillExists) {
    if (rebindIfActiveKept) {
      if (endedShelfOwner == activeId) {
        await resumeFreshSystemShelf(scope, activeId);
      } else {
        await scope.binder.rebindActive();
      }
    }
  } else {
    // Auto-activation must not bypass PIN gates ([activate] rejects local
    // PIN profiles without a pin; protected Plex Home profiles would PIN
    // prompt at bind time) — skip protected profiles instead.
    Profile? next;
    for (final profile in result.profiles) {
      if (!profile.isPinProtected) {
        next = profile;
        break;
      }
    }
    // The removal was a user action: mark the hand-off activation as
    // user-initiated so the binder binds it (bypassing the initial-bind
    // defer and any suppressed failed-bind marker).
    if (next != null) scope.binder.markUserInitiatedActivation(next.id);
    final activated = next != null && await scope.active.activate(next);
    if (!activated) {
      await scope.active.clearActiveProfile();
      await scope.binder.rebindActive();
    }
  }
  await scope.hiddenLibraries?.refresh();
  return false;
}

/// Rebinds a surviving owner before admitting fresh shelf publication.
///
/// A failed rebind deliberately leaves the owner invalidated and the native
/// shelf empty.
Future<void> resumeFreshSystemShelf(SessionTeardownScope scope, String profileId) async {
  if (scope.active.activeId != profileId) return;
  try {
    await scope.binder.rebindIfActive(profileId);
    if (scope.active.activeId != profileId) return;
    scope.shelf.beginProfileSession(profileId);
    if (scope.multiServer.hasConnectedServers) {
      await scope.discover?.load();
    }
  } catch (error, stackTrace) {
    appLogger.w('Failed to restore system shelf after profile teardown', error: error, stackTrace: stackTrace);
  }
}

Future<String?> _activeProfileUsingConnection(SessionTeardownScope scope, String connectionId) async {
  final active = scope.active.active;
  if (active == null) return null;
  final usesConnection =
      active.parentConnectionId == connectionId ||
      (await scope.profileConnections.listForProfile(active.id)).any((row) => row.connectionId == connectionId);
  if (!usesConnection || scope.active.activeId != active.id) return null;
  return active.id;
}

Future<bool> confirmAndDeleteProfile(
  BuildContext context, {
  required Profile profile,
  required String title,
  required String message,
  String? confirmText,
  bool Function()? isActionCurrent,
}) async {
  final confirmed = await showDeleteConfirmation(context, title: title, message: message, confirmText: confirmText);
  if (!confirmed || !context.mounted || !(isActionCurrent?.call() ?? true)) return false;

  try {
    final scope = SessionTeardownScope.of(context);
    final signOut = <String>{};
    final links = await scope.profileConnections.listForProfile(profile.id);
    for (final link in links) {
      final account = await scope.connections.getPlexAccount(link.connectionId);
      if (account == null || _usesPlexHomeDirectly(scope, account.id)) continue;
      final users = await scope.profileConnections.listForConnection(account.id);
      if (users.any((user) => user.profileId != profile.id)) continue;
      if (!context.mounted || !(isActionCurrent?.call() ?? true)) return false;
      if (await showConfirmDialog(
        context,
        title: t.profiles.signOutPlexTitle,
        message: t.profiles.signOutPlexMessage(displayName: account.displayLabel),
        cancelText: t.common.no,
        confirmText: t.profiles.signOut,
        isDestructive: true,
      )) {
        signOut.add(account.id);
      }
    }
    if (!context.mounted || !(isActionCurrent?.call() ?? true)) return false;
    await deleteProfile(context, profile, signOutPlexAccounts: signOut);
    return true;
  } catch (error, stackTrace) {
    appLogger.w('Failed to delete profile ${profile.id}', error: error, stackTrace: stackTrace);
    if (context.mounted) {
      await showErrorDialog(context, t.errors.failedToDeleteProfile(displayName: profile.displayName));
    }
    return false;
  }
}

bool _usesPlexHomeDirectly(SessionTeardownScope scope, String accountId) =>
    scope.active.active?.parentConnectionId == accountId ||
    (scope.plexHome.current[accountId]?.any(
          (user) => scope.storage.getProfileLastUsed(
            plexHomeProfileId(accountConnectionId: accountId, homeUserUuid: user.uuid),
          ) != null,
        ) ??
        false);

/// Delete a local profile and everything it owns: downloads, sync rules,
/// downloads' collection membership, queued watch actions, join rows (pruning
/// now-unreferenced Jellyfin connections), last-used marker, and user-scoped
/// prefs. Only sign out of a Plex login if it was approved and is still unused.
Future<void> deleteProfile(BuildContext context, Profile profile, {Set<String> signOutPlexAccounts = const {}}) async {
  final scope = SessionTeardownScope.of(context);
  final endedOwner = scope.active.activeId == profile.id ? profile.id : null;
  final progress = endedOwner == null ? null : ScopedLoadingDialogController();
  final timer = Stopwatch()..start();
  final elapsedByStage = <String, int>{};
  void recordStage(String stage) {
    elapsedByStage[stage] = timer.elapsedMilliseconds;
    timer.reset();
  }

  try {
    if (progress != null) {
      progress.show(
        scope.navigator.context,
        builder: (_) => const PopScope(
          canPop: false,
          child: Dialog.fullscreen(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [CircularProgressIndicator(), SizedBox(height: 20), Text('Removing profile…')],
              ),
            ),
          ),
        ),
      );
      await progress.ready;
      await WidgetsBinding.instance.endOfFrame;
      recordStage('dialog');
    }
    await withEndedProfileSession(scope, endedOwner, () async {
      recordStage('shelf');
      await scope.downloads.deleteDownloadsForProfile(profile.id);
      recordStage('downloads');
      await scope.database.deleteSyncRulesForProfile(profile.id);
      await scope.database.deleteDownloadCollectionsForProfile(profile.id);
      await scope.database.deleteWatchActionsForProfile(profile.id);
      await scope.database.deleteMusicSessionForProfile(profile.id);
      await scope.database.deleteScreenTimeForProfile(profile.id);
      await scope.database.deleteScreenTimeSessionsForProfile(profile.id);
      final allowedSignOuts = signOutPlexAccounts.isEmpty
          ? signOutPlexAccounts
          : (await scope.profileConnections.listForProfile(profile.id))
                .map((link) => link.connectionId)
                .where(signOutPlexAccounts.contains)
                .toSet();
      await scope.cleanup.removeAllProfileConnections(profile.id);
      await scope.profileRegistry.remove(profile.id);
      for (final accountId in allowedSignOuts) {
        if (!_usesPlexHomeDirectly(scope, accountId) && await scope.connections.removeUnlinkedPlexAccount(accountId)) {
          await scope.storage.clearPlexHomeUsersCache(accountId);
        }
      }
      recordStage('database and connections');

      final settings = SettingsService.instanceOrNull;
      if (settings == null) {
        await scope.storage.deleteLocalProfilePreferences(profile.id);
      } else {
        await settings.deleteProfileSettings(
          profile.id,
          remove: (settingsKey) => scope.storage.deleteLocalProfilePreferences(profile.id, settingsKey: settingsKey),
        );
      }
      recordStage('preferences');

      await settleSessionAfterRemoval(scope, endedShelfOwner: endedOwner);
      recordStage('session');
    });
    if (progress != null) await WidgetsBinding.instance.endOfFrame;
  } finally {
    await progress?.dismiss();
    recordStage('finish');
    final total = elapsedByStage.values.fold(0, (total, stage) => total + stage);
    appLogger.i('Profile removal took $total ms: $elapsedByStage');
  }
}

/// Ends [endedOwner]'s system-shelf session (when non-null), runs [body], and
/// on failure resumes a fresh shelf session for that owner before rethrowing.
///
/// Only the pause/recover scaffolding is shared: the success-path resume
/// decision (re-begin vs rebind) belongs to each teardown flow's [body].
Future<T> withEndedProfileSession<T>(SessionTeardownScope scope, String? endedOwner, Future<T> Function() body) async {
  if (endedOwner != null) {
    await scope.shelf.endProfileSession(endedOwner);
  }
  try {
    return await body();
  } catch (_) {
    if (endedOwner != null) {
      await resumeFreshSystemShelf(scope, endedOwner);
    }
    rethrow;
  }
}

/// Sign out of a Plex account after confirmation: the account connection,
/// its virtual Plex Home profiles, and their borrowed connections are all
/// removed. Plex exposes no reliable single-session revoke
/// endpoint, so the server side is untouched — the user can revoke the
/// device via plex.tv.
///
/// Downloads the account's profiles own are kept unless the user opts in to
/// deleting them. Kept downloads retain their ownership rows: Plex Home
/// profile ids derive from the account and home-user identities, so those
/// owners become valid again when the same account signs back in, and the
/// rows' profile-scoped Plex namespace keeps other profiles from adopting
/// them meanwhile.
///
/// Returns true when the sign-out ran, false when cancelled or the account
/// no longer exists.
Future<bool> confirmAndSignOutPlexAccount(BuildContext context, {required String accountConnectionId}) async {
  final account = await context.read<ConnectionRegistry>().getPlexAccount(accountConnectionId);
  if (account == null || !context.mounted) return false;
  final accountServerIds = {for (final server in account.servers) server.clientIdentifier};

  final database = context.read<AppDatabase>();
  final plannedForPrompt = await planPlexAccountConnectionRemoval(
    account: account,
    profileConnections: context.read<ProfileConnectionRegistry>(),
  );
  final hasDownloads = await _plexAccountRemovalOwnsDownloads(database, plannedForPrompt, accountServerIds);
  if (!context.mounted) return false;

  final title = t.profiles.signOutPlexTitle;
  final message = t.profiles.signOutPlexMessage(displayName: account.displayLabel);
  final bool deleteDownloads;
  if (hasDownloads) {
    final choice = await showConfirmWithSwitchDialog(
      context,
      title: title,
      message: message,
      confirmText: t.profiles.signOut,
      switchTitle: t.profiles.signOutPlexDeleteDownloads,
      switchSubtitle: t.profiles.signOutPlexDeleteDownloadsDescription,
      isDestructive: true,
    );
    if (choice == null) return false;
    deleteDownloads = choice;
  } else {
    final confirmed = await showDeleteConfirmation(
      context,
      title: title,
      message: message,
      confirmText: t.profiles.signOut,
    );
    if (!confirmed) return false;
    deleteDownloads = false;
  }
  if (!context.mounted) return false;

  final scope = SessionTeardownScope.of(context);
  try {
    // Re-plan: Plex Home refreshes can add join rows while the dialog is open.
    final removal = await planPlexAccountConnectionRemoval(
      account: account,
      profileConnections: scope.profileConnections,
    );
    final endedOwner = await _activeProfileUsingConnection(scope, accountConnectionId);
    final navigatedAway = await withEndedProfileSession(scope, endedOwner, () async {
      if (deleteDownloads) {
        // Physical download cleanup can fail. Finish it while the account and
        // every ownership join still exist so a retry can resolve the same
        // plan instead of stranding files without an owner.
        for (final profileId in removal.removedVirtualProfileIds) {
          await scope.downloads.deleteDownloadsForProfile(profileId);
        }
        for (final profileId in removal.borrowerProfileIds) {
          await scope.downloads.releaseDownloadsForProfileServers(profileId, accountServerIds);
        }
      }

      await scope.cleanup.removePlexAccountConnection(account, plannedRemoval: removal);
      for (final profileId in removal.removedVirtualProfileIds) {
        await scope.database.deleteSyncRulesForProfile(profileId);
        await scope.database.deleteDownloadCollectionsForProfile(profileId);
        await scope.database.deleteWatchActionsForProfile(profileId);
        await scope.database.deleteMusicSessionForProfile(profileId);
        await scope.database.deleteScreenTimeForProfile(profileId);
        await scope.database.deleteScreenTimeSessionsForProfile(profileId);
      }

      return settleSessionAfterRemoval(scope, rebindIfActiveKept: true, endedShelfOwner: endedOwner);
    });
    if (!navigatedAway && context.mounted) {}
    return true;
  } catch (e, st) {
    appLogger.w('Plex sign-out failed for $accountConnectionId', error: e, stackTrace: st);
    if (context.mounted) {
      unawaited(showErrorDialog(context, t.profiles.signOutFailed));
    }
    return false;
  }
}

/// Whether a sign-out following [removal] could release any download:
/// everything the account's Plex Home profiles own, plus borrowers'
/// downloads from the account's servers.
Future<bool> _plexAccountRemovalOwnsDownloads(
  AppDatabase database,
  PlexAccountRemoval removal,
  Set<String> accountServerIds,
) async {
  for (final profileId in removal.removedVirtualProfileIds) {
    if ((await database.getDownloadOwnerKeysForProfile(profileId)).isNotEmpty) return true;
  }
  for (final profileId in removal.borrowerProfileIds) {
    for (final globalKey in await database.getDownloadOwnerKeysForProfile(profileId)) {
      final parsed = parseGlobalKey(globalKey);
      if (parsed != null && accountServerIds.contains(parsed.serverId)) return true;
    }
  }
  return false;
}

/// Confirm the device-wide sign-out consistently from every profile menu.
Future<bool> confirmAndLogoutAllProfiles(BuildContext context) async {
  if (!await ensureParentAccess(context) || !context.mounted) return false;
  final confirmed = await showConfirmDialog(
    context,
    title: t.profiles.signOutDevice,
    message: t.messages.logoutDeviceConfirm,
    confirmText: t.profiles.signOutDevice,
    isDestructive: true,
  );
  if (!confirmed || !context.mounted) return false;
  try {
    await logoutAllProfiles(context);
    return true;
  } catch (error, stackTrace) {
    appLogger.w('Device logout failed', error: error, stackTrace: stackTrace);
    if (context.mounted) await showErrorDialog(context, t.profiles.signOutFailed);
    return false;
  }
}

/// Remove the active local profile only when another local adult remains and
/// no child is left without its linked parent.
Future<void> confirmAndRemoveCurrentProfile(BuildContext context) async {
  final active = context.read<ActiveProfileProvider>();
  final profile = active.active;
  final kids = KidsProfileService.instance;
  bool eligible() => profile != null && profile.isLocal && active.activeId == profile.id && !kids.isActiveKids &&
      active.profiles.any((p) => p.id != profile.id && p.isLocal && !kids.isKids(p.id)) &&
      !active.profiles.any((p) => kids.parentFor(p.id) == profile.id);
  if (!eligible() || !await ensureParentAccess(context) || !context.mounted || !eligible()) return;
  await confirmAndDeleteProfile(
    context,
    profile: profile!,
    title: t.profiles.deleteProfileTitle,
    message: 'Remove ${profile.displayName} from this device? This deletes the profile’s local settings, activity and downloads. Other profiles remain.',
    confirmText: t.profiles.deleteProfileButton,
    isActionCurrent: eligible,
  );
}

/// Full device logout clears profiles, credentials, downloads, and account
/// data, then returns to the first sign-in screen. The caller confirms first.
Future<void> logoutAllProfiles(BuildContext context) async {
  final progress = ScopedLoadingDialogController();
  final rootNavigator = Navigator.of(context, rootNavigator: true);
  progress.show(rootNavigator.context, builder: (_) => const PopScope(
    canPop: false,
    child: Dialog.fullscreen(
      child: Center(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 20),
          Text('Signing out of this device…'),
        ],
      )),
    ),
  ));
  try {
    await progress.ready;
    if (!context.mounted) return;
    // Paint the opaque transition before server/profile notifications rebuild
    // the outgoing Discover page with its now-disconnected session.
    await WidgetsBinding.instance.endOfFrame;
    if (!context.mounted) return;
    await _logoutAllProfiles(context);
  } finally {
    await progress.dismiss();
  }
}

Future<void> _logoutAllProfiles(BuildContext context) async {
  final scope = SessionTeardownScope.of(context);
  final accountPreferences = context.read<AccountPreferencesController>();
  final companionRemote = context.read<CompanionRemoteProvider>();
  final playbackState = context.read<PlaybackStateProvider>();

  Future<void> timed(String stage, Future<void> Function() action) async {
    final elapsed = Stopwatch()..start();
    try {
      await action();
    } finally {
      appLogger.i('Device sign-out $stage: ${elapsed.elapsedMilliseconds}ms');
    }
  }

  final activeOwner = scope.active.activeId;
  if (activeOwner != null) {
    await timed('system shelf', () => scope.shelf.endProfileSession(activeOwner));
  }
  await timed('companion remote', companionRemote.resetForLogout);
  // Remove files while their metadata and credentials still exist, so a failed
  // deletion does not strand files after the account rows have gone.
  await timed('downloads', scope.downloads.deleteAllDownloadsForLogout);
  // Credentials and the signed-out users' server-side preferences go first so
  // nothing below can read them back as the next sign-in's defaults.
  await timed('credentials and settings', () async {
    await scope.storage.clearUserData();
    await SettingsService.instanceOrNull?.clearProfileSettingsForLogout(scope.active.profiles.map((profile) => profile.id));
  });
  accountPreferences.repository.clear();
  scope.multiServer.clearAllConnections();
  // Drop the profile/connection rows so the next sign-in starts clean and
  // doesn't bind to stale tokens or orphaned profile rows.
  await timed('profiles and account data', () async {
  await scope.profileConnections.clear();
  await scope.profileRegistry.clear();
  await ProfileAppearanceService.instance.clearForLogout();
  await scope.connections.clear();
  await scope.plexHome.clearAll();
  // Clear the provider as well as the persisted marker before returning to
  // sign-in. Otherwise a new server can bind to the previous in-memory user.
  await scope.active.clearActiveProfile();
  await scope.active.reloadFromStorage();
  await scope.storage.clearAllProfileLastUsed();
  await scope.storage.clearAllUserScopedPreferences();
  // Queued watch actions, sync rules and downloads' collection membership are
  // keyed by the profiles that just ceased to exist; left behind they'd
  // strand forever (or worse, replay through the next sign-in's clients).
  await scope.database.clearAllWatchActions();
  await scope.database.clearAllSyncRules();
  await scope.database.clearAllDownloadCollections();
  await scope.database.clearAllScreenTime();
  await scope.database.clearAllScreenTimeSessions();
  await scope.database.delete(scope.database.musicSessions).go();
  // Downloads are gone, so pinned offline metadata must go too.
  await scope.database.delete(scope.database.apiCache).go();
  await scope.hiddenLibraries?.refresh();
  });
  playbackState.clearShuffle();

  if (scope.navigator.mounted) {
    unawaited(scope.navigator.pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const AuthScreen()), (_) => false));
  }
}
