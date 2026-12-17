import 'dart:async';

import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';
import '../../../media/media_file_info.dart';
import '../../../media/media_item.dart';
import '../../../media/media_server_client.dart';
import '../../../utils/app_logger.dart';
import '../../../utils/dialogs.dart';
import '../../../utils/error_message_utils.dart';
import '../../../utils/platform_detector.dart';
import '../../bottom_sheet_page_scaffold.dart';
import '../../file_info_bottom_sheet.dart';
import '../../overlay_sheet.dart';
import '../../tv_surface.dart';
import 'tv_player_drawer.dart';

/// Keep the opener, including an open player drawer, underneath the reader.
Future<void> showTvFileInfo(BuildContext context, MediaServerClient client, MediaItem item) => showScopedDialog<void>(
  context: context,
  tvLayout: TvSurfaceLayout.detail,
  builder: (context) => Material(
    color: Theme.of(context).colorScheme.surface,
    child: PlayerFileInfoPage(client: client, item: item, onBack: () => Navigator.pop(context)),
  ),
);

class PlayerFileInfoPage extends StatefulWidget {
  const PlayerFileInfoPage({super.key, required this.client, required this.item, this.onBack});

  final MediaServerClient client;
  final MediaItem item;
  final VoidCallback? onBack;

  @override
  State<PlayerFileInfoPage> createState() => _PlayerFileInfoPageState();
}

class _PlayerFileInfoPageState extends State<PlayerFileInfoPage> {
  MediaFileInfo? _fileInfo;
  String? _failure;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    MediaFileInfo? fileInfo;
    String? failure;
    try {
      fileInfo = await widget.client.getFileInfo(widget.item);
      if (fileInfo == null) failure = t.messages.fileInfoNotAvailable;
    } catch (error, stackTrace) {
      appLogger.w('Failed to load file info in the player', error: error, stackTrace: stackTrace);
      failure = t.messages.errorLoadingFileInfo(error: localizedErrorReason(error));
    }
    if (!mounted) return;
    setState(() {
      _fileInfo = fileInfo;
      _failure = failure;
    });
    if (widget.onBack == null) OverlaySheetController.maybeOf(context)?.refocus();
  }

  void _back() => (widget.onBack ?? OverlaySheetController.of(context).pop)();

  @override
  Widget build(BuildContext context) {
    final fileInfo = _fileInfo;
    if (fileInfo != null) {
      return FileInfoBottomSheet(fileInfo: fileInfo, title: widget.item.displayTitle, onBack: _back);
    }
    final failure = _failure;
    if (PlatformDetector.isTV()) {
      return TvPlayerDrawer(
        title: t.fileInfo.title,
        onBack: _back,
        child: Center(
          child: failure == null ? const CircularProgressIndicator() : Text(failure, textAlign: TextAlign.center),
        ),
      );
    }
    return BottomSheetPageScaffold(
      title: t.fileInfo.title,
      onBack: _back,
      showHeaderBorder: false,
      child: SizedBox(
        height: 160,
        child: Center(
          child: failure == null
              ? const CircularProgressIndicator()
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(failure, textAlign: TextAlign.center),
                ),
        ),
      ),
    );
  }
}
