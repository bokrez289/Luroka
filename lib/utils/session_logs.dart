import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app_logger.dart';
import 'log_redaction_manager.dart';

/// A bounded crash-recovery log. Only the main app isolate opens the files.
class SessionLogs {
  SessionLogs(this._directory, {this.maxBytes = 512 * 1024});

  static final instance = SessionLogs(getApplicationCacheDirectory);

  final Future<Directory> Function() _directory;
  final int maxBytes;
  final _pending = Queue<List<int>>();
  int _pendingBytes = 0;
  File? _current;
  File? _previous;
  Future<void> _work = Future.value();
  Timer? _timer;
  bool _writing = false;
  bool _started = false;

  void start() {
    if (_started) return;
    _started = true;
    _serialize(() async {
      final directory = await _directory();
      await directory.create(recursive: true);
      final current = File(p.join(directory.path, 'session-log.jsonl'));
      final previous = File(p.join(directory.path, 'previous-session-log.jsonl'));
      if (await current.exists()) await current.rename(previous.path);
      _current = current;
      _previous = previous;
      final temporary = File('${current.path}.tmp');
      if (await temporary.exists()) await temporary.delete();
    });
  }

  void add(LogEntry entry) {
    if (!_started || entry.estimatedSize > maxBytes) return;
    final text = LogRedactionManager.redactForUpload(entry.format(entry.timestamp.toIso8601String()));
    final bytes = utf8.encode('${jsonEncode(text)}\n');
    if (bytes.length > maxBytes ~/ 2) return;
    _pending.add(bytes);
    _pendingBytes += bytes.length;
    while (_pendingBytes > maxBytes ~/ 2) {
      _pendingBytes -= _pending.removeFirst().length;
    }
    _scheduleWrite();
  }

  void _scheduleWrite() {
    if (_timer != null || _writing || _pending.isEmpty) return;
    _timer = Timer(const Duration(seconds: 2), () => unawaited(flush()));
  }

  Future<void> flush() {
    _timer?.cancel();
    _timer = null;
    if (_writing) return _work.then((_) => flush());
    if (_pending.isEmpty) return _work;
    _writing = true;
    return _serialize(() async {
      try {
        final file = _current;
        final bytes = _pending.expand((record) => record).toList();
        _pending.clear();
        _pendingBytes = 0;
        if (file == null || bytes.isEmpty) return;
        final length = await file.exists() ? await file.length() : 0;
        if (length + bytes.length > maxBytes) {
          final old = await file.readAsBytes();
          // Cut at an entry boundary. A temporary file keeps the original
          // recoverable if the app dies partway through compaction.
          final start = old.indexOf(10, length - maxBytes ~/ 2);
          final temporary = await File(
            '${file.path}.tmp',
          ).writeAsBytes([if (start >= 0) ...old.skip(start + 1), ...bytes], flush: true);
          await temporary.rename(file.path);
        } else {
          await file.writeAsBytes(bytes, mode: FileMode.append, flush: true);
        }
      } finally {
        _writing = false;
        _scheduleWrite();
      }
    });
  }

  Future<List<String>> readPrevious() async {
    await _work;
    final file = _previous;
    if (file == null) return [];
    try {
      final lines = const Utf8Decoder(allowMalformed: true).convert(await file.readAsBytes());
      return [for (final line in const LineSplitter().convert(lines)) ?_readRecord(line)];
    } on FileSystemException {
      return [];
    }
  }

  static String? _readRecord(String line) {
    try {
      final value = jsonDecode(line);
      return value is String ? value : null;
    } on FormatException {
      return null; // The last write may have been interrupted.
    }
  }

  Future<void> clear() {
    _timer?.cancel();
    _timer = null;
    _pending.clear();
    _pendingBytes = 0;
    return _serialize(() async {
      for (final file in [
        _current,
        _previous,
        if (_current case final current?) File('${current.path}.tmp'),
      ].nonNulls) {
        if (await file.exists()) await file.delete();
      }
    }, ignoreErrors: false);
  }

  Future<void> _serialize(Future<void> Function() operation, {bool ignoreErrors = true}) {
    final next = _work.then((_) => operation());
    // Logging must never break the app or recursively report disk failures.
    _work = next.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return ignoreErrors ? _work : next;
  }
}
