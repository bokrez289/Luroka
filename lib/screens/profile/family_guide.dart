import '../../i18n/kids_labels.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../media/ids.dart';
import '../../media/catalog_item_ref.dart';
import '../../media/media_item.dart';
import '../../media/media_item_types.dart';
import '../../models/catalog/catalog_item.dart';
import '../../providers/catalog_sources_provider.dart';
import '../../providers/discover_provider.dart';
import '../../services/kids_profile_service.dart';
import '../../services/kids_world_catalog.dart';
import '../../utils/error_dialog.dart';
import '../../utils/provider_extensions.dart';
import '../../i18n/strings.g.dart';

class FamilyGuide extends StatefulWidget {
  const FamilyGuide({super.key, required this.child, required this.parent, this.item});
  final String child, parent;
  final MediaItem? item;
  @override
  State<FamilyGuide> createState() => _FamilyGuideState();
}

class _FamilyGuideState extends State<FamilyGuide> {
  final kids = KidsProfileService.instance;
  late final scan = KidsWorldCache.diagnostics(widget.child);
  bool busy = false;
  String status = '';
  bool get authorized =>
      !kids.isActiveKids && kids.activeId == widget.parent && kids.parentFor(widget.child) == widget.parent;
  Map get reports => kids.reportsFor(widget.child);

  Future<void> _write(Future<void> Function() action) async {
    if (!authorized || busy) return;
    setState(() => busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted && authorized) await showErrorDialog(context, t.kids.saveFailed);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _scan() async {
    final catalogs = context.read<CatalogSourcesProvider?>();
    final source = catalogs?.tmdbSource;
    final cinema = catalogs?.familyCinemeta;
    final discover = context.read<DiscoverProvider?>();
    final items = <String, MediaItem>{
      if (widget.item case final item?)
        item.globalKey: item
      else if (discover != null)
        for (final hub in discover.hubs)
          for (final item in hub.items)
            if ((item.isMovie || item.isShow) && item.serverId != null && !item.isCatalogItem) item.globalKey: item,
    };
    var done = 0;
    var failed = 0;
    for (final item in items.values) {
      if (!mounted || !authorized) return;
      setState(() => status = t.kidsUi.checkingTitles(number: done + 1, total: items.length));
      final old = reports[item.globalKey] as Map?;
      final record = <String, dynamic>{
        ...?old?.cast<String, dynamic>(),
        'title': item.displayTitle,
        'server': item.contentRating,
        'year': item.year,
      };
      try {
        final client = context.tryGetMediaClientForServer(ServerId(item.serverId!));
        if (client == null) throw StateError('Server unavailable');
        final ids = CatalogItemIds.fromExternal(
          await client.fetchExternalIds(item.id).timeout(const Duration(seconds: 6)),
        );
        if (!mounted || !authorized) return;
        var mismatch = false;
        if (RegExp(r'^tt\d+$').hasMatch(ids.imdb ?? '')) {
          record['imdb'] = ids.imdb;
          if (cinema != null) {
            try {
              final meta = await cinema.familyMetadata(item.kind, ids.imdb!);
              if (!mounted || !authorized) return;
              mismatch = meta != null && ids.tmdb != null && meta.ids.tmdb != null && ids.tmdb != meta.ids.tmdb;
              if (meta != null && !mismatch) {
                final clues = KidsProfileService.contentClues(meta);
                if ('${record['clues']}' != '$clues') record.remove('reviewed');
                record['clues'] = clues;
              }
            } catch (_) {
              // Optional text clues never replace an age certification.
            }
          }
        }
        if (!mounted || !authorized) return;
        if (mismatch) {
          record['mismatch'] = true;
          record.remove('reviewed');
          failed++;
        } else if (source != null) {
          final ratings = await source.familyCertifications(item.kind, ids);
          if (ratings.isNotEmpty) {
            record.remove('mismatch');
            record['ratings'] = ratings;
          } else {
            failed++;
          }
        }
      } catch (_) {
        failed++;
      }
      if (!mounted || !authorized) return;
      if (old?['server'] != item.contentRating || '${old?['ratings']}' != '${record['ratings']}')
        record.remove('reviewed');
      await kids.updateGuide(widget.child, widget.parent, key: item.globalKey, report: record);
      done++;
    }
    status = done == 0
        ? t.kidsUi.labelNoLibraryTitlesOnHomeOpenAMovie
        : [
            t.kidsUi.checkedTitles(count: done),
            t.kidsUi.failedTitles(count: failed),
            if (source == null) t.kidsUi.labelConnectTmdbInDiscoverForCertifications,
          ].join(' · ');
  }

  Future<void> _review(String key) async {
    if (!authorized) return;
    final report = Map<String, dynamic>.from(reports[key] as Map);
    final levels = Map<String, int>.from(report['levels'] as Map? ?? {});
    final query = Uri.encodeQueryComponent(report['title'] as String);
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, refresh) => AlertDialog(
          scrollable: true,
          title: Text(report['title']),
          content: SizedBox(
            width: 460,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_labels(report)),
                Text(t.kidsUi.labelAParentRatingCanFillAMissingRating),
                DropdownButtonFormField<int>(
                  initialValue: report['parentAge'] ?? -1,
                  decoration: InputDecoration(labelText: t.kidsUi.labelParentMinimumAge),
                  items: [
                    for (final age in [-1, 0, 6, 7, 12, 13, 14, 15, 16, 17, 18])
                      DropdownMenuItem(value: age, child: Text(age < 0 ? t.kidsUi.labelNotSet : '$age+')),
                  ],
                  onChanged: (v) => refresh(() {
                    if (v == null || v < 0) {
                      report.remove('parentAge');
                    } else {
                      report['parentAge'] = v;
                    }
                  }),
                ),
                for (final category in KidsProfileService.sensitivities.keys)
                  _severity(
                    category,
                    levels[category],
                    t.kidsUi.labelNotAssessed,
                    (value) => refresh(() {
                      if (value == null) {
                        levels.remove(category);
                      } else {
                        levels[category] = value;
                      }
                    }),
                  ),
                SwitchListTile(
                  title: Text(t.kidsUi.labelBlockThisTitle),
                  value: report['blocked'] == true,
                  onChanged: (v) => refresh(() => report['blocked'] = v),
                ),
                Wrap(
                  children: [
                    for (final link in {
                      'BBFC': 'https://www.bbfc.co.uk/search?q=$query',
                      'Common Sense Media': 'https://www.commonsensemedia.org/search/$query',
                      if (report['imdb'] != null)
                        'IMDb Parents Guide': 'https://www.imdb.com/title/${report['imdb']}/parentalguide/',
                    }.entries)
                      TextButton(
                        onPressed: () async {
                          if (!authorized) return;
                          try {
                            if (await launchUrl(Uri.parse(link.value), mode: LaunchMode.externalApplication)) return;
                          } catch (_) {}
                          if (ctx.mounted) await showErrorDialog(ctx, t.kidsUi.cannotOpen(name: link.key));
                        },
                        child: Text(link.key),
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(t.common.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t.common.save)),
          ],
        ),
      ),
    );
    if (!mounted || !authorized || result != true) return;
    await _write(
      () => kids.updateGuide(
        widget.child,
        widget.parent,
        key: key,
        report: {...report, 'levels': levels, 'reviewed': true},
      ),
    );
  }

  String _labels(Map report) => [
    if (report['mismatch'] == true) t.kidsUi.labelConflictingTitleIdsCheckYourServerMatch,
    t.kidsUi.serverRating(name: report['server'] ?? t.kidsUi.labelUnrated),
    ...?report['ratings'] as List?,
    if ((report['clues'] as List? ?? const []).isNotEmpty)
      t.kidsUi.contentClues(name: (report['clues'] as List).cast<String>().map(kidsLabel).join(', ')),
    if (report['parentAge'] != null) t.kidsUi.parentRating(name: "${report['parentAge']}+"),
    if (report['blocked'] == true) t.kidsUi.labelBlocked,
  ].join(' · ');

  Widget _severity(String title, int? current, String unset, ValueChanged<int?> change) => DropdownButtonFormField<int>(
    key: ValueKey('$title:$current'),
    initialValue: current ?? -1,
    decoration: InputDecoration(labelText: kidsLabel(title)),
    isExpanded: true,
    items: [
      DropdownMenuItem(value: -1, child: Text(unset)),
      for (final (i, label) in KidsProfileService.severityNames.indexed)
        DropdownMenuItem(value: i, child: Text(kidsLabel(label))),
    ],
    onChanged: busy ? null : (value) => change(value == -1 ? null : value),
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: kids,
    builder: (context, _) {
      if (!authorized) return const SizedBox.shrink();
      final guide = kids.guideFor(widget.child);
      final limits = Map<String, int>.from(guide['limits'] as Map? ?? {});
      final entries = reports.entries.where((e) => widget.item == null || e.key == widget.item!.globalKey).toList();
      bool pending(Map r) => r['reviewed'] != true && KidsProfileService.needsReview(r);
      return Scaffold(
        appBar: AppBar(title: Text(t.kidsUi.labelFamilyIntelligence)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    widget.item?.displayTitle ?? t.kidsUi.labelFamilyGuide,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  if (widget.item == null)
                    SwitchListTile(
                      title: Text(t.kidsUi.labelMovieNightCinemaIntro),
                      subtitle: Text(t.kidsUi.labelShowTheTheatreWhileTheMovieLoads),
                      value: kids.cinemaIntroFor(widget.child),
                      onChanged: busy
                          ? null
                          : (v) => _write(() => kids.allowCinemaIntro(widget.child, widget.parent, v)),
                    ),
                  if (widget.item == null)
                    FutureBuilder<String?>(
                      future: scan,
                      builder: (_, snapshot) {
                        final log = snapshot.data;
                        if (!authorized || log == null) return const SizedBox.shrink();
                        return ExpansionTile(
                          title: Text(t.kidsUi.labelWorldsLibraryCheck),
                          subtitle: Text(log.split('\n').first),
                          children: [
                            ListTile(
                              title: Text(
                                log.contains('\n')
                                    ? log.split('\n').skip(1).join('\n')
                                    : t.kidsUi.labelAllAvailableLibrariesLoaded,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  const SizedBox(height: 12),
                  Text(t.kidsUi.labelCheckUsUkAndGermanCertificationsThroughTmdb),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: busy ? null : () => _write(_scan),
                    icon: const Icon(Icons.fact_check_outlined),
                    label: Text(
                      widget.item == null ? t.kidsUi.labelCheckMoviesAndShowsOnHome : t.kidsUi.labelCheckThisTitle,
                    ),
                  ),
                  if (busy) const LinearProgressIndicator(),
                  if (status.isNotEmpty) Text(status),
                  if (widget.item == null) ...[
                    SwitchListTile(
                      title: Text(t.kidsUi.labelOnlyVerifiedTitles),
                      subtitle: Text(t.kidsUi.labelHideUncheckedTitlesAndConflictingRatingsUntilReviewed),
                      value: guide['verifiedOnly'] == true,
                      onChanged: busy
                          ? null
                          : (v) => _write(() => kids.updateGuide(widget.child, widget.parent, verifiedOnly: v)),
                    ),
                    ExpansionTile(
                      title: Text(t.kidsUi.labelContentLimits),
                      subtitle: Text(t.kidsUi.labelMaximumIntensityAllowed),
                      children: [
                        Text(t.kidsUi.labelUsesYourAssessmentsAndEnglishMetadataCluesUnlabelled),
                        for (final category in KidsProfileService.sensitivities.keys)
                          _severity(
                            category,
                            limits[category],
                            t.kidsUi.labelNoLimit,
                            (v) => _write(() {
                              if (v == null) {
                                limits.remove(category);
                              } else {
                                limits[category] = v;
                              }
                              return kids.updateGuide(widget.child, widget.parent, limits: limits);
                            }),
                          ),
                      ],
                    ),
                  ],
                  for (final review in [true, false]) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 24),
                      child: Text(
                        review ? t.kidsUi.labelNeedsReview : t.kidsUi.labelCheckedTitles,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    for (final entry in entries.where((e) => pending(e.value) == review))
                      ListTile(
                        title: Text(entry.value['title']),
                        subtitle: Text(_labels(entry.value)),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: busy ? null : () => _review(entry.key),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
