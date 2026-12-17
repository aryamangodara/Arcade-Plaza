import 'package:flutter/material.dart';

import '../models/connectivity.dart';
import '../models/games.dart';
import '../widgets/admob_banner.dart';
import '../widgets/double_back_to_exit.dart';
import '../widgets/game_card.dart';
import '../widgets/no_internet.dart';
import 'game_screen.dart';
import 'main_drawer.dart';

class FavoriteGamesScreen extends StatelessWidget {
  const FavoriteGamesScreen({super.key});

  static const routeName = '/fav-screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites'), centerTitle: true),
      backgroundColor: Colors.amber,
      drawer: const MainDrawer(),
      body: DoubleBackToExit(
        child: favoriteGames.isEmpty
            ? const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    'You dont have any favorite games, try adding some',
                  ),
                ),
              )
            : ValueListenableBuilder<bool?>(
                valueListenable: ConnectivityService.instance.isOnline,
                builder: (context, isOnline, _) {
                  if (isOnline == false) return const NoInternet();
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: favoriteGames.length,
                          itemBuilder: (ctx, i) {
                            final game = favoriteGames[i];
                            return InkWell(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (ctx) => GameScreen(game),
                                ),
                              ),
                              child: GameCard(game),
                            );
                          },
                        ),
                      ),
                      const AdMobBanner(),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
