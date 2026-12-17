import 'dart:io';

import 'package:flutter/foundation.dart';

class AdHelper {
  // Facebook Audience Network
  static String get fbBannerAdId {
    if (Platform.isAndroid) {
      return '296800735446599_301410258318980';
    }
    return ''; // No iOS placement yet.
  }

  // Google AdMob. Debug builds use Google's official test unit IDs so that
  // development never requests live ads (which can get the account flagged).
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return kDebugMode
          ? 'ca-app-pub-3940256099942544/6300978111'
          : 'ca-app-pub-3140938214583211/5818873432';
    } else if (Platform.isIOS) {
      return kDebugMode ? 'ca-app-pub-3940256099942544/2934735716' : '';
    }
    throw UnsupportedError('Unsupported platform');
  }
}
