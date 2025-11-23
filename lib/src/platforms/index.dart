import 'dart:io';

import 'package:torrent_engine/torrent_engine.dart';

export 'src/android/foreground_service.dart';
export 'src/android/default_session.dart';
export 'src/ios/default_session.dart';

Future<void> initDefaultDownloadDir(Engine engine) async {
  if (Platform.isAndroid) {
    await initAndroidDefaultDownloadDir(engine);
  }
  if (Platform.isIOS) {
    await initIOSDefaultDownloadDir(engine);
  }
}
