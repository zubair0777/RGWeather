import 'dart:io';

class AdHelper {
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-1009241231806786/1572536076';
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }
}
