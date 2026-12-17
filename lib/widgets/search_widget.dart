import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/games_search_controller.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key, required this.hintText});

  final String hintText;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GamesSearchController>();
    return SizedBox(
      height: 60,
      child: Center(
        child: TextField(
          autofocus: true,
          decoration: InputDecoration(
            icon: const Icon(Icons.search, color: Colors.white),
            suffixIcon: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: controller.closeSearch,
            ),
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.white),
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          onChanged: controller.filterList,
        ),
      ),
    );
  }
}
