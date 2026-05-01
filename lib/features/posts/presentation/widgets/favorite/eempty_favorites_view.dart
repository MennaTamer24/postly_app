// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class EmptyFavoritesView extends StatelessWidget {
  const EmptyFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: 80,
            color: isDark ? Colors.white10 : Colors.grey.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            "No favorites yet ❤️",
            style: TextStyle(
              color: isDark ? Colors.white38 : Colors.grey,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
