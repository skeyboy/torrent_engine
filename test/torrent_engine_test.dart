import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:torrent_engine/torrent_engine.dart';

Future<void> main() async {
  test('adds one to input values', () {});

  final engine = TransmissionEngine.engine;
  engine.init();
  final status = await engine.addTorrent(
    'magnet:?xt=urn:btih:B17F9F70D9426C38EBB97F78F872913F1E2489C0',
    null,
    null,
  );
  print(" status: $status ");

  DateTime now = DateTime.now();
  final torrents = await engine.fetchTorrents();
  await Future.delayed(Duration(seconds: 5 * 60), () => {print('done')});
}
