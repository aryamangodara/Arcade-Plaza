import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

/// App-wide online/offline state, started once from main().
class ConnectivityService {
  ConnectivityService._();

  static final ConnectivityService instance = ConnectivityService._();

  /// Null until the first check finishes; screens treat that as online so the
  /// game list doesn't flash the offline message on startup.
  final ValueNotifier<bool?> isOnline = ValueNotifier<bool?>(null);

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  void initialise() {
    if (_subscription != null) return;
    final connectivity = Connectivity();
    connectivity.checkConnectivity().then(_checkStatus);
    _subscription = connectivity.onConnectivityChanged.listen(_checkStatus);
  }

  Future<void> _checkStatus(List<ConnectivityResult> results) async {
    if (results.every((result) => result == ConnectivityResult.none)) {
      isOnline.value = false;
      return;
    }
    // A network interface can be up without real internet access, so confirm
    // with a DNS lookup.
    try {
      final lookup = await InternetAddress.lookup('www.google.com');
      isOnline.value = lookup.isNotEmpty && lookup.first.rawAddress.isNotEmpty;
    } on SocketException {
      isOnline.value = false;
    }
  }
}
