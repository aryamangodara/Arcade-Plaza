import 'package:facebook_audience_network/facebook_audience_network.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';

import '../controllers/games_search_controller.dart';
import '../models/ad_helper.dart';
import '../models/connectivity.dart';
import '../widgets/double_back_to_exit.dart';
import '../widgets/game_card.dart';
import '../widgets/no_internet.dart';
import '../widgets/search_widget.dart';
import 'game_screen.dart';
import 'main_drawer.dart';

class GamesListScreen extends StatefulWidget {
  const GamesListScreen({super.key});

  static const routeName = '/home-screen';

  @override
  State<GamesListScreen> createState() => _GamesListScreenState();
}

class _GamesListScreenState extends State<GamesListScreen> {
  @override
  void initState() {
    super.initState();
    _checkForUpdate();
  }

  // Runs once. The update flow is started here, not in build, so it isn't
  // re-triggered on every rebuild.
  Future<void> _checkForUpdate() async {
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability == UpdateAvailability.updateAvailable) {
        await InAppUpdate.performImmediateUpdate();
      }
    } catch (_) {
      // Not installed from Play Store (e.g. debug builds) or check failed.
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GamesSearchController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: controller.isSearching
                ? SearchWidget(hintText: 'Search')
                : const Text('Arcade Plaza'),
            centerTitle: true,
            actions: [
              if (!controller.isSearching)
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: controller.openSearch,
                ),
            ],
          ),
          drawer: const MainDrawer(),
          backgroundColor: Colors.amber,
          body: DoubleBackToExit(
            child: controller.visibleGames.isEmpty
                ? const Center(
                    child: Text(
                      'No games found!',
                      style: TextStyle(fontSize: 42),
                    ),
                  )
                : ValueListenableBuilder<bool?>(
                    valueListenable: ConnectivityService.instance.isOnline,
                    builder: (context, isOnline, _) {
                      if (isOnline == false) return const NoInternet();
                      final visibleGames = controller.visibleGames;
                      return Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.all(5),
                              itemCount: visibleGames.length,
                              itemBuilder: (ctx, i) {
                                final game = visibleGames[i];
                                return InkWell(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (ctx) => GameScreen(game),
                                    ),
                                  ),
                                  child: GameCard(
                                    game,
                                    key: ValueKey(game.title),
                                    showFavoriteButton: true,
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            height: 50,
                            child: FacebookBannerAd(
                              bannerSize: BannerSize.STANDARD,
                              placementId: AdHelper.fbBannerAdId,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}
