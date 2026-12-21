import '../../i18n/kids_labels.dart';
import '../../i18n/strings.g.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../watch_together/providers/watch_together_provider.dart';
import '../../providers/offline_mode_provider.dart';
import '../../media/media_server_client.dart';
import '../../profiles/active_profile_provider.dart';
import '../../providers/companion_remote_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/kids_world_catalog.dart';
import '../../theme/kids_style.dart';
import '../../utils/media_image_helper.dart';
import '../../utils/platform_detector.dart';
import '../../utils/video_player_navigation.dart';
import '../optimized_media_image.dart';
import 'family_choice.dart';
import 'kids_avatar.dart';
import '../../models/kids_avatar.dart';
import 'kids_worlds.dart';
import 'kids_artwork.dart';

enum _Step { lobby, seats, mood, nominees, voting, pass, tie, draw, winner, history, scenes }

const _scenes = cinemaScenes;
List<String> get _reactions => [t.kidsUi.labelNotTonight, t.kidsUi.labelIdWatchIt, t.kidsUi.labelLoveIt];

Widget movieNightArt(MediaItem movie, MediaServerClient? client) {
  Widget fallback() => Image.asset(worldAsset(14), fit: BoxFit.cover);
  if (client == null) return fallback();
  Widget backdrop() {
    final path = movie.artPath;
    if (path == null || path.isEmpty || path == movie.thumbPath) return fallback();
    return OptimizedMediaImage(
      client: client,
      imagePath: path,
      imageType: ImageType.art,
      fit: BoxFit.cover,
      placeholder: (_, _) => fallback(),
      errorWidget: (_, _, _) => fallback(),
    );
  }

  if (movie.thumbPath?.isNotEmpty != true) return backdrop();
  return OptimizedMediaImage(
    client: client,
    imagePath: movie.thumbPath,
    imageType: ImageType.poster,
    fit: BoxFit.cover,
    placeholder: (_, _) => fallback(),
    errorWidget: (_, _, _) => backdrop(),
  );
}

class MovieNight extends StatefulWidget {
  const MovieNight({
    super.key,
    required this.catalog,
    required this.changes,
    required this.name,
    required this.resolve,
    required this.play,
    required this.pick,
    required this.active,
    required this.openList,
  });
  final KidsWorldCatalog catalog;
  final Listenable changes;
  final String name;
  final MediaServerClient? Function(MediaItem) resolve;
  final Future<void> Function(MediaItem, MovieTicket)? play;
  final Future<MediaItem?> Function(String, Iterable<MediaItem>) pick;
  final bool Function() active;
  final VoidCallback openList;
  @override
  State<MovieNight> createState() => _MovieNightState();
}

class _MovieNightState extends State<MovieNight> {
  final kids = KidsProfileService.instance;
  String get owner => widget.catalog.owner;
  late final viewers = <String>{owner};
  final guests = <String, KidsAvatarKind>{};
  final scores = <String, int>{};
  final runoff = <String, int>{};
  List<MediaItem> nominees = [], ballot = [];
  _Step step = _Step.lobby;
  int voter = 0, index = 0, minutes = 0;
  String mood = 'Anything';
  bool solo = false, draw = false, results = false, opening = false;
  MediaItem? winner;
  VoidCallback? cancelInvite;
  late final profiles = {
    owner: widget.name,
    for (final p in context.read<ActiveProfileProvider?>()?.profiles ?? [])
      if (p.id != owner && kids.isKids(p.id) && kids.parentFor(p.id) == kids.parentFor(owner)) p.id: p.displayName,
  };
  List<String> get seats => [for (final id in viewers) profiles[id] ?? t.kidsUi.labelViewer, ...guests.keys];
  String get scene => kids.cinemaFor(owner);
  bool get live => mounted && widget.active() && kids.isActiveKids && kids.activeId == owner;
  @override
  void dispose() {
    cancelInvite?.call();
    super.dispose();
  }

  void go(_Step next) {
    cancelInvite?.call();
    cancelInvite = null;
    if (live) setState(() => step = next);
  }

  void back() {
    go(switch (step) {
      _Step.nominees => solo ? _Step.lobby : _Step.mood,
      _Step.mood => _Step.seats,
      _Step.voting || _Step.pass || _Step.tie || _Step.draw || _Step.winner => _Step.nominees,
      _ => _Step.lobby,
    });
  }

  void message(String text) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
  int? get budget {
    final now = DateTime.now();
    final limits = <int>[
      if (minutes > 0) minutes * 60000,
      if (kids.remainingMs case final int ms) ms,
      for (final id in viewers)
        if (kids.minutesToBed(id, now) case final int m) m * 60000 - now.second * 1000 - now.millisecond,
    ];
    return limits.isEmpty ? null : limits.reduce(min);
  }

  List<MediaItem> eligible(Iterable<MediaItem> source) {
    final limit = budget;
    return kids.familyMovies(source, viewers, DateTime.now(), includeEpisodes: true).where((m) {
      final duration = m.durationMs ?? 0;
      if (m.isEpisode && (limit == null || limit > 3600000 || m.shouldHideSpoiler)) return false;
      if (m.mediaVersions?.isNotEmpty == true && !m.mediaVersions!.any((v) => v.isPlayable)) return false;
      if (widget.play == null && widget.resolve(m) == null) return false;
      return (limit == null || duration > 0 && duration <= limit) && (minutes != -1 || duration >= 3600000);
    }).toList();
  }

  void suggest({bool shuffle = false}) {
    final all = widget.catalog;
    final matching = all.groups[mood]?.map((i) => i.globalKey).toSet() ?? {};
    final likes = [for (final id in viewers) kids.favoriteKeys(id).toSet()];
    final seen = {for (final id in viewers) ...kids.replayKeys(id)};
    final history = kids.nights(owner);
    final shared = history
        .where(
          (n) =>
              n['rating'] == 2 &&
              n['seats'] is List &&
              (n['seats'] as List).length == seats.length &&
              seats.every((n['seats'] as List).contains),
        )
        .map((n) => n['key'])
        .toSet();
    final sharedGenres = {
      for (final m in all.items)
        if (shared.contains(m.globalKey)) ...?m.genres,
    };
    final recent = history.take(5).map((n) => n['key']).toSet();
    final disliked = history.where((n) => n['rating'] == 0).map((n) => n['key']).toSet();
    final previous = shuffle ? nominees.map((m) => m.globalKey).toSet() : <String>{};
    final saved = kids.collectionKeys(owner, KidsProfileService.collections.first).toSet();
    final pool = eligible(all.items);
    final interests = {
      for (final m in pool)
        if (likes.any((s) => s.contains(m.globalKey)) ||
            history.any((n) => n['key'] == m.globalKey && n['rating'] == 2))
          ...?m.genres,
    };
    final ranked = <({MediaItem item, double score})>[];
    final random = Random();
    for (final m in pool) {
      final k = m.globalKey;
      final familiar = likes.where((s) => s.contains(k)).length;
      if (mood == 'New to us' && seen.contains(k) ||
          mood == 'Favourites' && familiar == 0 ||
          worldArt.containsKey(mood) && !matching.contains(k)) {
        continue;
      }
      ranked.add((
        item: m,
        score:
            random.nextDouble() +
            familiar * 4 +
            ((m.genres?.any(sharedGenres.contains) ?? false) ? 4 : 0) +
            (seen.contains(k) ? 0 : 3) +
            (saved.contains(k) ? 3 : 0) +
            ((m.genres?.any(interests.contains) ?? false) ? 2 : 0) -
            (recent.contains(k) ? 12 : 0) -
            (disliked.contains(k) ? 20 : 0) -
            (previous.contains(k) ? 50 : 0),
      ));
    }
    ranked.sort((a, b) => b.score.compareTo(a.score));
    nominees = ranked.take(6).map((e) => e.item).toList();
    go(_Step.nominees);
  }

  void start({bool finalRound = false}) {
    if (!finalRound) {
      scores.clear();
      runoff.clear();
      draw = false;
      ballot = [...nominees];
    }
    voter = 0;
    index = 0;
    go(_Step.voting);
  }

  void rate(int points) {
    if (!live || step != _Step.voting || ModalRoute.of(context)?.isCurrent != true) return;
    final key = ballot[index].globalKey;
    final totals = runoff.isEmpty ? scores : runoff;
    totals[key] = (totals[key] ?? 0) + points;
    if (++index < ballot.length) {
      go(_Step.voting);
      return;
    }
    index = 0;
    if (++voter < seats.length) {
      go(_Step.pass);
      return;
    }
    final best = totals.values.reduce(max);
    final leaders = ballot.where((m) => totals[m.globalKey] == best).toList();
    if (best == 0) {
      go(_Step.nominees);
      message(t.kidsUi.labelNoTakersThisTimeTryShufflingTheMovies);
      return;
    }
    if (leaders.length > 1 && runoff.isEmpty) {
      ballot = leaders;
      for (final m in leaders) {
        runoff[m.globalKey] = 0;
      }
      go(_Step.tie);
      return;
    }
    draw = leaders.length > 1;
    leaders.shuffle();
    if (draw && !KidsStyle.reduceMotion(context) && !kids.windingDown) {
      ballot = leaders;
      go(_Step.draw);
    } else {
      reveal(leaders.first);
    }
  }

  void reveal(MediaItem m, {bool automatic = false}) {
    if (automatic) {
      scores.clear();
      runoff.clear();
      draw = false;
    }
    winner = m;
    results = false;
    go(_Step.winner);
  }

  Future<void> play() async {
    if (opening) return;
    final m = winner!;
    if (!live || eligible([m]).isEmpty) {
      go(_Step.lobby);
      message(t.kidsUi.labelThisMovieIsNoLongerAvailableForEveryone);
      return;
    }
    final chosen = !kids.cinemaIntroFor(owner)
        ? 'Off'
        : scene == 'Shuffle'
        ? (_scenes.keys.toList()..shuffle()).first
        : scene;
    final ticket = MovieTicket(owner, m.globalKey, chosen, seats);
    final profiles = context.read<ActiveProfileProvider?>();
    final generation = profiles?.identityMutationGeneration;
    bool current() =>
        live &&
        profiles?.identityMutationGeneration == generation &&
        profiles?.isBinding != true &&
        (ticket.started || kids.familyMovies([m], viewers, DateTime.now(), includeEpisodes: true).isNotEmpty);
    setState(() => opening = true);
    try {
      if (widget.play != null) {
        await widget.play!(m, ticket);
      } else {
        await navigateToVideoPlayer(context, metadata: m, movieTicket: ticket, isLaunchCurrent: current);
      }
    } finally {
      if (mounted) setState(() => opening = false);
    }
    if (!live || !ticket.started) return;
    go(_Step.lobby);
    if (ticket.completed && mounted && ModalRoute.of(context)?.isCurrent == true) {
      final night = kids.nights(owner).firstOrNull;
      if (night != null && night['key'] == ticket.key) await react(night);
    }
  }

  Widget art(MediaItem movie) => movieNightArt(movie, widget.resolve(movie));

  Widget action(String label, IconData icon, VoidCallback? tap, {bool primary = false}) => FilledButton.icon(
    autofocus: primary && PlatformDetector.isTV(),
    onPressed: tap,
    icon: Icon(icon),
    style: FilledButton.styleFrom(
      backgroundColor: primary
          ? cinemaAccent
          : kids.usesAfterglow
          ? Colors.white12
          : const Color(0xff243c5c),
      foregroundColor: primary ? const Color(0xff081529) : Colors.white,
      minimumSize: primary && step == _Step.winner && PlatformDetector.isTV() ? const Size(216, 60) : const Size(0, 50),
    ),
    label: Text(label, textAlign: TextAlign.center),
  );
  Widget buttons(List<Widget> children) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Wrap(alignment: WrapAlignment.center, runSpacing: 10, spacing: 10, children: children),
  );
  Widget grid(List<Widget> cards, {bool portrait = false}) => LayoutBuilder(
    builder: (_, bounds) {
      final cols = portrait
          ? PlatformDetector.isTV() && bounds.maxWidth >= 600
                ? 6
                : (bounds.maxWidth / 150).floor().clamp(2, 6)
          : bounds.maxWidth >= 680
          ? 3
          : 2;
      final width = ((bounds.maxWidth - 12 * (cols - 1)) / cols).floorToDouble();
      return Wrap(
        alignment: WrapAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final card in cards)
            SizedBox(width: width, height: portrait ? width * 1.52 : (width * .69).clamp(132, 208), child: card),
        ],
      );
    },
  );
  Widget seat(int i) => i < viewers.length
      ? KidsAvatar(avatar: kids.avatarFor(viewers.elementAt(i)), size: 46, older: kids.usesAfterglow)
      : KidsAvatar(avatar: guests[seats[i]]!, size: 46, older: kids.usesAfterglow);
  Future<void> addSomeone() async {
    var name = t.kidsUi.labelGuest, nameField = t.kidsUi.labelGuest;
    var avatar = KidsAvatarKind.fox;
    final guest = await showDialog<(String, KidsAvatarKind)>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) {
          final valid = name.trim().isNotEmpty && !seats.any((s) => s.toLowerCase() == name.trim().toLowerCase());
          return AlertDialog(
            title: Text(t.kidsUi.labelAddSomeone),
            scrollable: true,
            content: SizedBox(
              width: 390,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final role in [
                        t.kidsUi.labelMum,
                        t.kidsUi.labelDad,
                        t.kidsUi.labelFriend,
                        t.kidsUi.labelGuest,
                      ])
                        ChoiceChip(
                          autofocus: role == t.kidsUi.labelMum,
                          label: Text(role),
                          selected: name == role,
                          onSelected: (_) => update(() => name = nameField = role),
                        ),
                    ],
                  ),
                  TextFormField(
                    key: ValueKey(nameField),
                    initialValue: name,
                    maxLength: 20,
                    decoration: InputDecoration(labelText: t.kidsUi.labelEnterAName),
                    onChanged: (v) => update(() => name = v),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final kind in [
                        KidsAvatarKind.fox,
                        KidsAvatarKind.dinosaur,
                        KidsAvatarKind.panda,
                        KidsAvatarKind.robot,
                        KidsAvatarKind.cat,
                        KidsAvatarKind.owl,
                      ])
                        IconButton(
                          tooltip: kidsAvatarLabel(kind),
                          style: IconButton.styleFrom(
                            backgroundColor: kind == avatar ? cinemaAccent : Colors.transparent,
                          ),
                          onPressed: () => update(() => avatar = kind),
                          icon: KidsAvatar(avatar: kind, size: 38, older: kids.usesAfterglow),
                        ),
                    ],
                  ),
                  if (!valid) Text(t.kidsUi.labelChooseADifferentName),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t.kidsUi.labelCancel)),
              FilledButton(
                onPressed: valid ? () => Navigator.pop(ctx, (name.trim(), avatar)) : null,
                child: Text(t.kidsUi.labelAdd),
              ),
            ],
          );
        },
      ),
    );
    if (guest != null && live && seats.length < 8) setState(() => guests[guest.$1] = guest.$2);
  }

  void setup(bool alone) {
    viewers
      ..clear()
      ..add(owner);
    guests.clear();
    solo = alone;
    minutes = 0;
    mood = 'Anything';
    if (alone) {
      suggest();
    } else {
      go(_Step.seats);
    }
  }

  Widget lobby() {
    final room = context.watch<WatchTogetherProvider?>();
    final compact = MediaQuery.sizeOf(context).width < 700;
    final shortcuts = [
      if (room != null && (room.isInSession || context.watch<OfflineModeProvider?>()?.isOffline != true))
        (t.kidsUi.labelWatchTogether, Icons.connected_tv, 'theatre-3', () => openKidsRoom(context)),
      if (kids.cinemaIntroFor(owner))
        (t.kidsUi.cinemaName(name: kidsLabel(scene)), Icons.theaters_outlined, 'projector', () => go(_Step.scenes)),
      (t.kidsUi.labelPastNights, Icons.history, 'history', () => go(_Step.history)),
    ];
    final family = CinemaTile(
      label: t.kidsUi.labelFamilyNight,
      first: true,
      art: Image.asset(
        kids.usesAfterglow ? cinemaAsset('theatre-10') : worldAsset(2),
        fit: BoxFit.cover,
        alignment: const Alignment(0, -.35),
      ),
      onTap: () => setup(false),
    );
    return Column(
      children: [
        if (compact) ...[SizedBox(width: double.infinity, height: 174, child: family), const SizedBox(height: 12)],
        grid([
          if (!compact) family,
          for (final e in [
            (t.kidsUi.labelJustMe, 1, () => setup(true)),
            (t.kidsUi.labelWatchLater, 29, widget.openList),
          ])
            CinemaTile(
              label: e.$1,
              art: Image.asset(
                kids.usesAfterglow && e.$2 == 1 ? cinemaAsset('theatre-11') : worldAsset(e.$2),
                fit: BoxFit.cover,
              ),
              onTap: e.$3,
            ),
        ]),
        if (kids.usesAfterglow || PlatformDetector.isTV()) ...[
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (_, bounds) {
              final scale = MediaQuery.textScalerOf(context).scale(13) / 13;
              final columns = (bounds.maxWidth / (100 * scale)).floor().clamp(1, shortcuts.length);
              final width = (bounds.maxWidth - 12 * (columns - 1)) / columns;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  for (final (label, _, art, tap) in shortcuts)
                    SizedBox(
                      width: width,
                      height:
                          (width * .69).clamp(108.0, PlatformDetector.isTV() ? 146.0 : 186.0) +
                          40 * (scale - 1).clamp(0, 2),
                      child: CinemaTile(
                        label: label,
                        compact: width < 180 * scale,
                        art: Image.asset(
                          !kids.usesAfterglow && art != 'theatre-3'
                              ? worldAsset(art == 'projector' ? 14 : 28)
                              : cinemaAsset(art),
                          fit: BoxFit.cover,
                        ),
                        onTap: tap,
                      ),
                    ),
                ],
              );
            },
          ),
        ] else
          buttons([for (final (label, icon, _, tap) in shortcuts) action(label, icon, tap)]),
      ],
    );
  }

  Widget setupSeats() {
    final size = MediaQuery.sizeOf(context).width >= 700 ? 92.0 : 72.0;
    Widget person(String name, KidsAvatarKind avatar, bool selected, VoidCallback? toggle, {bool guest = false}) {
      final content = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              KidsAvatar(avatar: avatar, size: size, older: kids.usesAfterglow),
              if (selected)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 13,
                    backgroundColor: cinemaAccent,
                    child: Icon(guest ? Icons.close : Icons.check, color: Colors.black, size: 18),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: size + 16,
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: selected ? cinemaAccent : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ),
        ],
      );
      return Semantics(
        selected: selected,
        child: toggle == null
            ? Padding(padding: const EdgeInsets.all(12), child: content)
            : TextButton(onPressed: toggle, child: content),
      );
    }

    return Column(
      children: [
        buttons([
          for (final id in profiles.keys)
            person(
              profiles[id]!,
              kids.avatarFor(id),
              viewers.contains(id),
              id == owner || seats.length >= 8 && !viewers.contains(id)
                  ? null
                  : () => setState(() {
                      if (!viewers.contains(id)) {
                        viewers.add(id);
                      } else {
                        viewers.remove(id);
                      }
                    }),
            ),
          for (final g in guests.entries)
            person(g.key, g.value, true, () => setState(() => guests.remove(g.key)), guest: true),
        ]),
        if (seats.length < 8) action(t.kidsUi.labelAddSomeone, Icons.person_add_alt_1, addSomeone),
        const SizedBox(height: 14),
        Text(t.kidsUi.labelEveryoneVotesGuestsFollowTheChildrensViewingLimits, textAlign: TextAlign.center),
        buttons([
          action(
            t.kidsUi.labelContinue,
            Icons.arrow_forward,
            seats.length < 2 ? null : () => go(_Step.mood),
            primary: true,
          ),
        ]),
      ],
    );
  }

  Widget moods() {
    final limit = budget;
    return Column(
      children: [
        grid([
          for (final m in ['Anything', 'Funny', 'Magic', 'Adventure', 'Animals', 'Favourites', 'New to us', 'Sleepy'])
            CinemaTile(
              label: m == mood ? '✓ ${kidsLabel(m)}' : kidsLabel(m),
              first: m == 'Anything',
              art: Image.asset(
                worldAsset(
                  worldArt[m] ??
                      (m == 'Favourites'
                          ? 26
                          : m == 'Anything'
                          ? 14
                          : 0),
                ),
                fit: BoxFit.cover,
              ),
              onTap: () => setState(() => mood = m),
            ),
        ]),
        buttons([
          for (final e in {
            0: t.kidsUi.labelAnyLength,
            30: t.kidsUi.labelUpTo30Min,
            60: t.kidsUi.labelUpTo1Hour,
            -1: t.kidsUi.labelFullMovie,
          }.entries)
            ChoiceChip(
              label: Text(e.value),
              selected: minutes == e.key,
              onSelected: (_) => setState(() => minutes = e.key),
            ),
        ]),
        if (limit != null)
          Text(
            [
              t.kidsUi.availableTime(count: max(0, limit ~/ 60000)),
              if (limit <= 3600000) t.kidsUi.labelIncludingShortEpisodes,
            ].join(' • '),
            style: TextStyle(color: cinemaAccent),
          ),
        buttons([
          action(t.kidsUi.labelSkipAndSurpriseUs, Icons.shuffle, () {
            mood = 'Anything';
            minutes = 0;
            suggest(shuffle: true);
          }),
          action(
            t.kidsUi.labelFindMovies,
            Icons.local_movies_outlined,
            seats.length < 2 ? null : () => suggest(),
            primary: true,
          ),
          action(
            t.kidsUi.labelPickForUs,
            Icons.casino_outlined,
            seats.length < 2
                ? null
                : () {
                    suggest();
                    if (nominees.isNotEmpty) reveal(nominees[kidsOpeningPick('night', nominees)], automatic: true);
                  },
          ),
        ]),
      ],
    );
  }

  Future<void> add([int? replace]) async {
    final pool = eligible(widget.catalog.items).where((m) => !nominees.any((n) => n.globalKey == m.globalKey));
    if (pool.isEmpty) {
      message(t.kidsUi.labelAllMatchingMoviesAreAlreadyHere);
      return;
    }
    final m = await widget.pick(t.kidsUi.labelChooseAnotherMovie, pool);
    if (m == null || !live || eligible([m]).isEmpty) return;
    setState(() {
      if (replace != null) {
        nominees[replace] = m;
      } else if (nominees.length == 6) {
        nominees.last = m;
      } else {
        nominees.add(m);
      }
    });
  }

  Widget review() => Column(
    children: [
      if (nominees.isEmpty) Text(t.kidsUi.labelNoMatchesYetTryAnotherMoodOrLength),
      grid([
        for (final (i, m) in nominees.indexed)
          CinemaTile(
            first: solo && i == 0,
            label: m.displayTitle,
            art: art(m),
            onTap: () => solo ? reveal(m, automatic: true) : add(i),
          ),
      ], portrait: true),
      buttons([
        if (nominees.isNotEmpty && !solo)
          action(t.kidsUi.labelStartVoting, Icons.how_to_vote, () => start(), primary: true),
        if (nominees.isNotEmpty)
          action(
            solo ? t.kidsUi.labelPickForMe : t.kidsUi.labelPickForUs,
            Icons.casino_outlined,
            () => reveal(nominees[kidsOpeningPick('night', nominees)], automatic: true),
          ),
        action(t.kidsUi.labelShuffle, Icons.shuffle, () => suggest(shuffle: true)),
        action(
          solo
              ? t.kidsUi.labelBrowseAll
              : nominees.length == 6
              ? t.kidsUi.labelReplaceLast
              : t.kidsUi.labelAddMovie,
          Icons.add,
          () async {
            if (!solo) {
              await add();
              return;
            }
            final item = await widget.pick(t.kidsUi.labelChooseYourMovie, eligible(widget.catalog.items));
            if (live && item != null) reveal(item, automatic: true);
          },
        ),
      ]),
    ],
  );
  Widget feature(MediaItem m, Widget controls) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 680 && size.aspectRatio > 1.15;
    final reveal = step == _Step.winner && PlatformDetector.isTV();
    final height = reveal
        ? (size.height * .62).clamp(230.0, 490.0)
        : wide
        ? 290.0
        : (size.height * .32).clamp(196.0, 352.0);
    final poster = ClipRRect(
      key: const ValueKey('movie-night-poster'),
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(width: height * 2 / 3, height: height, child: art(m)),
    );
    final title = Text(
      m.displayTitle,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: reveal ? 32 : 24,
        color: Colors.white,
        shadows: const [Shadow(blurRadius: 8)],
      ),
    );
    final info = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (reveal)
          ClearLogoImage(
            client: widget.resolve(m),
            logoPath: m.clearLogoPath,
            width: size.width * .38,
            height: height * .28,
            alignment: Alignment.center,
            fallbackWidth: size.width * .5,
            showFallbackWhileLoading: true,
            fallbackBuilder: (_) => title,
          )
        else
          title,
        Text(
          [
            if (m.durationMs != null) t.kidsUi.minutesShort(count: (m.durationMs! / 60000).ceil()),
            ?m.contentRating,
          ].join(' • '),
          style: TextStyle(color: cinemaAccent),
        ),
        controls,
      ],
    );
    return wide
        ? Row(
            children: [
              poster,
              const SizedBox(width: 24),
              Expanded(child: info),
            ],
          )
        : SizedBox(
            width: double.infinity,
            child: Column(children: [poster, const SizedBox(height: 16), info]),
          );
  }

  Widget voting() {
    final m = ballot[index];
    final remote = context.watch<CompanionRemoteProvider?>();
    return Column(
      children: [
        if (index + 1 < ballot.length)
          Offstage(child: SizedBox(width: 200, height: 290, child: art(ballot[index + 1]))),
        feature(
          m,
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  seat(voter),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(t.kidsUi.label01Or2Points, style: TextStyle(color: Colors.white70)),
                  ),
                ],
              ),
              LinearProgressIndicator(
                value: (index + 1) / ballot.length,
                color: cinemaAccent,
                backgroundColor: Colors.white12,
              ),
              buttons([
                for (final (i, label) in _reactions.indexed)
                  action(
                    label,
                    [Icons.thumb_down_outlined, Icons.thumb_up_outlined, Icons.favorite][i],
                    () => rate(i),
                    primary: i == 1,
                  ),
              ]),
              if (remote != null && remote.isHost && remote.isConnected && remote.connectedDevice != null)
                action(t.kidsUi.voteDevice(name: remote.connectedDevice!.name), Icons.phone_android, () {
                  cancelInvite?.call();
                  cancelInvite = remote.inviteFamilyChoice(m.displayTitle, _reactions, rate);
                }),
            ],
          ),
        ),
      ],
    );
  }

  Widget drawWheel() => Column(
    children: [
      Icon(Icons.arrow_drop_down_rounded, color: cinemaAccent, size: 46),
      TweenAnimationBuilder<double>(
        tween: Tween(begin: -6 * pi, end: 0),
        duration: const Duration(milliseconds: 2200),
        curve: Curves.easeOutCubic,
        onEnd: () {
          if (live && step == _Step.draw) reveal(ballot.first);
        },
        builder: (_, angle, child) => Transform.rotate(angle: angle, child: child),
        child: SizedBox.square(
          dimension: 250,
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Color(0xff263c63)),
                ),
              ),
              for (final (i, m) in ballot.indexed)
                Transform.rotate(
                  angle: 2 * pi * i / ballot.length,
                  child: Align(
                    alignment: const Alignment(0, -.9),
                    child: ClipOval(child: SizedBox.square(dimension: 72, child: art(m))),
                  ),
                ),
              Icon(Icons.movie_filter_outlined, color: cinemaAccent, size: 40),
            ],
          ),
        ),
      ),
    ],
  );
  Widget theatreBackdrop(MediaItem? movie) {
    final client = movie == null ? null : widget.resolve(movie);
    final path = movie?.resolvedBackdropPaths.firstOrNull;
    Widget fallback() => Image.asset(cinemaAsset('theatre-${_scenes[scene] ?? 0}'), fit: BoxFit.cover);
    return Stack(
      fit: StackFit.expand,
      children: [
        if (client == null || path == null)
          fallback()
        else
          OptimizedMediaImage(
            client: client,
            imagePath: path,
            imageType: ImageType.featureArt,
            fit: BoxFit.cover,
            placeholder: (_, _) => fallback(),
            errorWidget: (_, _, _) => fallback(),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: kids.usesAfterglow
                  ? [cinemaBackground.withValues(alpha: .74), Colors.black54, cinemaBackground]
                  : [Colors.black54, Colors.black45, cinemaBackground],
            ),
          ),
        ),
        for (final x in [-.8, .8])
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(x, -1),
                radius: .72,
                colors: [
                  cinemaAccent.withValues(alpha: kids.usesAfterglow ? .18 : .32),
                  Colors.transparent,
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget ticket() {
    final m = winner!;
    final privateCinema = PlatformDetector.isTV() && kids.usesAfterglow;
    final key = m.globalKey;
    return Stack(
      alignment: Alignment.topCenter,
      fit: StackFit.passthrough,
      children: [
        Column(
          children: [
            TweenAnimationBuilder<double>(
              duration: KidsStyle.motion(context, 550),
              tween: Tween(begin: privateCinema ? .97 : .86, end: 1),
              curve: privateCinema ? Curves.easeOutCubic : Curves.easeOutBack,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: feature(
                m,
                Column(
                  children: [
                    if (scores.isNotEmpty)
                      Text(
                        [
                          t.kidsUi.pointTotal(score: '${scores[key]} / ${2 * seats.length}'),
                          if (runoff.isNotEmpty) '${t.kidsUi.labelFinalVote}: ${runoff[key]} / ${2 * seats.length}',
                        ].join('  •  '),
                      ),
                    if (draw) Text(t.kidsUi.labelStillTiedARandomDrawPickedThisMovie),
                    const SizedBox(height: 10),
                    buttons([
                      action(t.kidsUi.labelStartMovie, Icons.play_arrow_rounded, opening ? null : play, primary: true),
                      if (scores.isNotEmpty)
                        action(
                          results ? t.kidsUi.labelHideResults : t.kidsUi.labelSeeResults,
                          Icons.poll,
                          () => setState(() => results = !results),
                        ),
                      if (!solo) action(t.kidsUi.labelVoteAgain, Icons.replay, () => start()),
                    ]),
                  ],
                ),
              ),
            ),
            if (results)
              for (final n in [...nominees]..sort((a, b) => scores[b.globalKey]!.compareTo(scores[a.globalKey]!)))
                ListTile(
                  leading: SizedBox(width: 38, child: art(n)),
                  title: Text(n.displayTitle),
                  trailing: Text('${scores[n.globalKey]} / ${seats.length * 2}'),
                ),
          ],
        ),
        if (!privateCinema && !KidsStyle.reduceMotion(context) && !kids.windingDown)
          Positioned.fill(
            child: IgnorePointer(
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 1500),
                builder: (_, v, _) => CustomPaint(painter: _Confetti(v)),
              ),
            ),
          ),
      ],
    );
  }

  Widget history() {
    final movies = {
      for (final m in widget.catalog.items)
        if (kids.allows(m)) m.globalKey: m,
    };
    final rows = [
      for (final n in kids.nights(owner))
        if (movies.containsKey(n['key'])) n,
    ];
    return Column(
      children: [
        if (rows.isEmpty) Text(t.kidsUi.labelMoviesYouStartHereWillAppearOnThis),
        for (final n in rows)
          ListTile(
            leading: SizedBox(width: 40, child: art(movies[n['key']]!)),
            title: Text(movies[n['key']]!.displayTitle),
            subtitle: Text('${n['date'].toString().split('T').first}  •  ${(n['seats'] as List).join(', ')}'),
            trailing: Icon(n['rating'] == 2 ? Icons.favorite : Icons.rate_review_outlined),
            onTap: () => react(n),
          ),
      ],
    );
  }

  Future<void> save(String value) async {
    try {
      await kids.setCinema(owner, value);
      if (live) go(_Step.lobby);
    } catch (_) {
      if (live) message(t.kidsUi.labelCouldNotSaveYourCinema);
    }
  }

  Future<void> react(Map night) async {
    final rating = await familyChoice(context, t.kidsUi.labelDidYouEnjoyIt, {
      2: t.kidsUi.labelLovedIt,
      1: t.kidsUi.labelItWasGood,
      0: t.kidsUi.labelNotForMe,
    });
    if (!live || rating == null) return;
    try {
      await kids.rateNight(owner, night['date'], rating);
    } catch (_) {
      if (live) message(t.kidsUi.labelCouldNotSaveYourRating);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([kids, widget.changes]),
    builder: (context, _) {
      if (!live) return const SizedBox.shrink();
      final (title, subtitle, body) = switch (step) {
        _Step.lobby => (t.kidsUi.labelMovieNight, t.kidsUi.welcomeName(name: widget.name), lobby()),
        _Step.seats => (t.kidsUi.labelWhosWatching, t.kidsUi.seatCount(count: seats.length), setupSeats()),
        _Step.mood => (t.kidsUi.labelWhatsTheMood, t.kidsUi.labelChooseAMoodAndALength, moods()),
        _Step.nominees => (
          t.kidsUi.labelTonightsNominees,
          solo ? t.kidsUi.labelChooseAMovieOrBrowseAll : t.kidsUi.labelChooseAPosterToReplaceIt,
          review(),
        ),
        _Step.voting => (
          t.kidsUi.turnName(name: seats[voter]),
          '${runoff.isEmpty ? t.kidsUi.labelMovie : t.kidsUi.labelFinalVote} ${t.kidsUi.movieCount(number: index + 1, total: ballot.length)}   •   ${t.kidsUi.voterCount(number: voter + 1, total: seats.length)}',
          voting(),
        ),
        _Step.pass => (
          t.kidsUi.passName(name: seats[voter]),
          t.kidsUi.labelYourVotesArePrivate,
          Column(
            children: [
              seat(voter),
              buttons([action(t.kidsUi.labelReady, Icons.play_arrow, () => go(_Step.voting), primary: true)]),
            ],
          ),
        ),
        _Step.tie => (
          t.kidsUi.labelItsATie,
          t.kidsUi.labelRateTheFinalistsAgainAnotherTieGoesTo,
          Column(
            children: [
              for (final m in ballot) Text(m.displayTitle),
              buttons([
                action(t.kidsUi.labelFinalVote, Icons.how_to_vote, () => start(finalRound: true), primary: true),
              ]),
            ],
          ),
        ),
        _Step.draw => (t.kidsUi.labelStillTied, t.kidsUi.labelLetTheWheelDecide, drawWheel()),
        _Step.winner => (
          scores.isEmpty ? t.kidsUi.labelTonightsMovie : t.kidsUi.labelTonightsWinner,
          draw ? t.kidsUi.labelChosenByDraw : null,
          ticket(),
        ),
        _Step.history => (t.kidsUi.labelPastNights, t.kidsUi.labelChooseAMovieToRateIt, history()),
        _Step.scenes => (
          t.kidsUi.labelYourCinema,
          t.kidsUi.labelRememberedForYourNextMovieNight,
          Column(
            children: [
              buttons([
                action(t.kidsUi.labelShuffle, Icons.shuffle, () => save('Shuffle')),
                action(t.kidsUi.labelNoIntro, Icons.skip_next, () => save('Off')),
              ]),
              grid([
                for (final e in _scenes.entries)
                  CinemaTile(
                    label: kidsLabel(e.key),
                    art: Image.asset(cinemaAsset('theatre-${e.value}'), fit: BoxFit.cover),
                    onTap: () => save(e.key),
                  ),
              ]),
            ],
          ),
        ),
      };
      return PopScope(
        canPop: step == _Step.lobby,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) back();
        },
        child: CinemaPage(
          key: ValueKey((step, voter, index)),
          backdrop: PlatformDetector.isTV() && (step == _Step.winner || kids.usesAfterglow && step == _Step.lobby)
              ? theatreBackdrop(step == _Step.winner ? winner : null)
              : null,
          title: title,
          subtitle: subtitle,
          art: 'theatre-${_scenes[scene] ?? 0}',
          child: DefaultTextStyle(
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white, fontSize: 17),
            child: body,
          ),
        ),
      );
    },
  );
}

class _Confetti extends CustomPainter {
  const _Confetti(this.t);
  final double t;
  @override
  void paint(Canvas canvas, Size size) {
    if (t == 1) return;
    final paint = Paint();
    final palette = [cinemaAccent, const Color(0xfff56d84), const Color(0xff82edcf)];
    for (int i = 0; i < 36; i++) {
      paint.color = palette[i % 3].withValues(alpha: 1 - t * t);
      final x = size.width * ((i * 37 % 97) / 100) + 8 * sin(i + 10 * t);
      final y = size.height * t * (.5 + (i % 6) / 10);
      if (PlatformDetector.isTV()) {
        final r = 3 + 5 * sin(pi * t);
        final star = Path();
        for (var j = 0; j < 8; j++) {
          final radius = j.isEven ? r : r * .28;
          final point = Offset(x, y) + Offset.fromDirection(j * pi / 4, radius);
          if (j == 0) {
            star.moveTo(point.dx, point.dy);
          } else {
            star.lineTo(point.dx, point.dy);
          }
        }
        canvas.drawPath(star..close(), paint);
      } else {
        canvas.drawLine(Offset(x, y), Offset(x + 5 * cos(i + t * 13), y + 7), paint..strokeWidth = 4);
      }
    }
  }

  @override
  bool shouldRepaint(_Confetti old) => old.t != t;
}
