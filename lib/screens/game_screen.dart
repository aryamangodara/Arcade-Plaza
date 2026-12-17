import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../models/games.dart';

/// Games that only play properly in landscape.
const _landscapeGames = {
  'Xibalba',
  'Missile Game',
  'Colonist.io',
  'Snail Bob',
  'Swooop',
  'Stickman Skate',
  'Cut the Rope Time Travel',
  'Paper Flight',
  'Conduct This',
  'Google\'s Packman',
  'Adam eve 4',
  'Adam and eve Zombies',
  'Dumb ways to die',
  'Will Hero',
  'Stickman Archer',
  'Penalty Shooters',
  'Moto X3',
  'Kung fu fight',
  'Apple Shooter',
  'Stickman Army-Defenders',
  'Plane Fight',
  'Fruit Chop',
  'Knight Ride',
  'Snake King',
  'Zombies can\'t Jump',
  'Snakes & Ladders',
  'City Cricket',
};

/// Plays a web game full screen in a WebView.
class GameScreen extends StatefulWidget {
  const GameScreen(this.game, {super.key});

  final Game game;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (_landscapeGames.contains(widget.game.title)) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
        ),
      );
    _loadGame();
  }

  // Clear first (as the old webview plugin did) so a game always loads fresh.
  Future<void> _loadGame() async {
    await _controller.clearCache();
    await _controller.loadRequest(Uri.parse(widget.game.gameUrl));
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading) const Center(child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}
