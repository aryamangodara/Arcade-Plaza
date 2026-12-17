import 'package:flutter/material.dart';

import '../models/games.dart';

/// Card showing a game's banner and title. With [showFavoriteButton], it also
/// has a heart that toggles the game in favorites.
class GameCard extends StatefulWidget {
  const GameCard(this.game, {super.key, this.showFavoriteButton = false});

  final Game game;
  final bool showFavoriteButton;

  @override
  State<GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<GameCard> {
  @override
  Widget build(BuildContext context) {
    final title = widget.game.title;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      margin: const EdgeInsets.all(10),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: Image.network(
              widget.game.imageUrl,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 160,
                child: Center(child: Icon(Icons.videogame_asset, size: 64)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Spacer(),
                Text(
                  title,
                  style: widget.showFavoriteButton
                      ? Theme.of(context).textTheme.headlineSmall
                      : const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                          color: Colors.pink,
                        ),
                ),
                if (widget.showFavoriteButton)
                  IconButton(
                    icon: Icon(
                      isGameFavorite(title)
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      color: Colors.pink,
                    ),
                    onPressed: () {
                      toggleFavorite(title);
                      setState(() {});
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
