import 'package:facebook_audience_network/facebook_audience_network.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'controllers/games_search_controller.dart';
import 'models/connectivity.dart';
import 'models/games.dart';
import 'screens/favorite_games_screen.dart';
import 'screens/games_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  FacebookAudienceNetwork.init();
  ConnectivityService.instance.initialise();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await fetchFavorites();
  Get.put(GamesSearchController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Arcade Plaza',
      theme: ThemeData(
        // Keep the original Material 2 look of the Play Store app.
        useMaterial3: false,
        fontFamily: 'Cairo',
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.pink)
            .copyWith(secondary: Colors.amber),
      ),
      home: const GamesListScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        FavoriteGamesScreen.routeName: (ctx) => const FavoriteGamesScreen(),
        GamesListScreen.routeName: (ctx) => const GamesListScreen(),
      },
    );
  }
}
