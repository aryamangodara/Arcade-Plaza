import 'dart:async';

import 'package:flutter/material.dart';

/// Requires a second back press within [interval] to leave the app, showing a
/// hint after the first. Built on [PopScope] so it works with Android's
/// predictive back gesture.
class DoubleBackToExit extends StatefulWidget {
  const DoubleBackToExit({
    super.key,
    required this.child,
    this.message = 'Tap back again to leave',
    this.interval = const Duration(seconds: 2),
  });

  final Widget child;
  final String message;
  final Duration interval;

  @override
  State<DoubleBackToExit> createState() => _DoubleBackToExitState();
}

class _DoubleBackToExitState extends State<DoubleBackToExit> {
  DateTime? _lastBackPress;
  Timer? _rearmTimer;

  @override
  void dispose() {
    _rearmTimer?.cancel();
    super.dispose();
  }

  bool get _canPop {
    final last = _lastBackPress;
    return last != null && DateTime.now().difference(last) < widget.interval;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _canPop,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        setState(() => _lastBackPress = DateTime.now());
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(widget.message), duration: widget.interval),
          );
        // Re-arm once the window passes so a later single press is blocked.
        _rearmTimer?.cancel();
        _rearmTimer = Timer(widget.interval, () {
          if (mounted) setState(() {});
        });
      },
      child: widget.child,
    );
  }
}
