import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart';
import 'package:luroka/utils/app_logger.dart';
import 'package:luroka/utils/log_redaction_manager.dart';
import 'package:luroka/utils/session_logs.dart';

void main() {
  test('redacted logs survive restart, stay bounded, and can be cleared', () async {
    final directory = await Directory.systemTemp.createTemp('luroka-session-test');
    addTearDown(() => directory.delete(recursive: true));
    SessionLogs launch() => SessionLogs(() async => directory, maxBytes: 512)..start();
    void log(SessionLogs store, String message) {
      store.add(LogEntry(timestamp: DateTime.utc(2026), level: Level.info, message: message));
    }

    LogRedactionManager.registerToken('private-token-for-log-test');
    addTearDown(LogRedactionManager.clearTrackedValues);
    final first = launch();
    log(first, 'oldest entry');
    await first.flush();
    for (var i = 0; i < 10; i++) {
      log(first, 'record $i ${'x' * 90}');
      await first.flush();
    }
    log(first, 'request https://private.example/secret with private-token-for-log-test');
    await first.flush();
    final current = File('${directory.path}/session-log.jsonl');
    expect(await current.length(), lessThanOrEqualTo(512));
    await current.writeAsString('"torn record', mode: FileMode.append);

    final second = launch();
    final previous = (await second.readPrevious()).join('\n');
    expect(previous, contains('request [REDACTED_URL] with [REDACTED_TOKEN]'));
    expect(previous, isNot(contains('oldest entry')));
    expect(previous, isNot(contains('torn record')));

    log(second, 'second session');
    await second.flush();
    final third = launch();
    expect(await third.readPrevious(), [contains('second session')]);
    log(third, 'unflushed entry');
    await third.clear();
    expect(await third.readPrevious(), isEmpty);
    expect(await launch().readPrevious(), isEmpty);
  });
}
