import 'package:get/get.dart';

import '../models/games.dart';

/// Search state for the games list. Named to avoid clashing with Flutter's
/// own Material `SearchController`.
class GamesSearchController extends GetxController {
  List<Game> visibleGames = games;
  bool isSearching = false;
  String query = '';

  void openSearch() {
    isSearching = true;
    update();
  }

  void filterList(String query) {
    final queryLower = query.toLowerCase();
    visibleGames = games
        .where((game) => game.title.toLowerCase().contains(queryLower))
        .toList();
    this.query = query;
    update();
  }

  void closeSearch() {
    visibleGames = games;
    query = '';
    isSearching = false;
    update();
  }
}
