import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'favorite_games_screen.dart';
import 'games_list_screen.dart';

const playStoreUrl =
    'https://play.google.com/store/apps/details?id=com.aryaman.arcade_plaza';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Center(
                child: Container(
                  height: 120,
                  width: 120,
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Image(
                    image: AssetImage('dev_assets/ic_launcher.png'),
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.explore),
            title: const Text('Explore Games'),
            onTap: () =>
                Navigator.of(context)
                    .pushReplacementNamed(GamesListScreen.routeName),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('My Favorites'),
            onTap: () =>
                Navigator.of(context)
                    .pushReplacementNamed(FavoriteGamesScreen.routeName),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.share),
            title: const Text('Share App'),
            onTap: () => SharePlus.instance.share(
              ShareParams(
                text:
                    'I play more than 50 awesome games on this app, that too without downloading: $playStoreUrl',
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Rate Us'),
            onTap: () => launchUrl(
              Uri.parse(playStoreUrl),
              mode: LaunchMode.externalApplication,
            ),
          ),
          const Spacer(),
          const Text('Made with ❤ by Aryaman Godara'),
        ],
      ),
    );
  }
}
