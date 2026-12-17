import 'package:arcade_plaza/controllers/games_search_controller.dart';
import 'package:arcade_plaza/models/games.dart';
import 'package:arcade_plaza/widgets/double_back_to_exit.dart';
import 'package:arcade_plaza/widgets/game_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('games catalogue', () {
    test('has games with unique titles and https/http URLs', () {
      expect(games, isNotEmpty);
      final titles = games.map((g) => g.title).toList();
      expect(titles.toSet().length, titles.length, reason: 'duplicate title');
      for (final game in games) {
        expect(Uri.parse(game.gameUrl).isAbsolute, isTrue, reason: game.title);
        expect(Uri.parse(game.imageUrl).isAbsolute, isTrue, reason: game.title);
      }
    });
  });

  group('GamesSearchController', () {
    test('filters by title case-insensitively and resets on close', () {
      final controller = GamesSearchController();
      final target = games.first.title;

      controller.openSearch();
      controller.filterList(target.toUpperCase());
      expect(controller.isSearching, isTrue);
      expect(controller.visibleGames.map((g) => g.title), contains(target));
      expect(
        controller.visibleGames.every(
          (g) => g.title.toLowerCase().contains(target.toLowerCase()),
        ),
        isTrue,
      );

      controller.filterList('no game is called this');
      expect(controller.visibleGames, isEmpty);

      controller.closeSearch();
      expect(controller.isSearching, isFalse);
      expect(controller.query, isEmpty);
      expect(controller.visibleGames.length, games.length);
    });
  });

  group('favorites', () {
    setUp(() => favoriteGames = []);

    test('first launch with nothing saved loads no favorites', () async {
      SharedPreferences.setMockInitialValues({});
      await fetchFavorites();
      expect(favoriteGames, isEmpty);
    });

    test('toggling saves, and fetching restores, favorites', () async {
      SharedPreferences.setMockInitialValues({});
      final title = games[1].title;

      await toggleFavorite(title);
      expect(isGameFavorite(title), isTrue);

      favoriteGames = [];
      await fetchFavorites();
      expect(favoriteGames.map((g) => g.title), [title]);

      await toggleFavorite(title);
      expect(isGameFavorite(title), isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('favoriteTitles'), isEmpty);
    });
  });

  group('widgets', () {
    testWidgets('GameCard shows title and toggles favorite', (tester) async {
      SharedPreferences.setMockInitialValues({});
      favoriteGames = [];
      final game = games.first;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: GameCard(game, showFavoriteButton: true)),
        ),
      );

      expect(find.text(game.title), findsOneWidget);
      expect(find.byIcon(Icons.favorite_outline), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite_outline));
      await tester.pump();
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(isGameFavorite(game.title), isTrue);
    });

    testWidgets('DoubleBackToExit needs two back presses to leave', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const Scaffold(
                    body: DoubleBackToExit(child: Text('inner')),
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // First back press stays on the screen and shows the hint.
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text('inner'), findsOneWidget);
      expect(find.text('Tap back again to leave'), findsOneWidget);

      // Second press inside the window leaves.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('inner'), findsNothing);
      expect(find.text('open'), findsOneWidget);
    });
  });
}
