// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class PostShareSheet extends StatelessWidget {
  final bool isDark;

  const PostShareSheet({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Share via",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ShareIcon(
                icon: Icons.facebook,
                label: "Facebook",
                color: Colors.blue,
                isDark: isDark,
              ),
              _ShareIcon(
                icon: Icons.camera_alt,
                label: "Instagram",
                color: Colors.pink,
                isDark: isDark,
              ),
              _ShareIcon(
                icon: Icons.message,
                label: "WhatsApp",
                color: Colors.green,
                isDark: isDark,
              ),
              _ShareIcon(
                icon: Icons.link,
                label: "Copy Link",
                color: Colors.grey,
                isDark: isDark,
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ShareIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isDark;

  const _ShareIcon({
    required this.icon,
    required this.label,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
      ],
    );
  }
}

void showPostShareOptions(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  showModalBottomSheet(
    context: context,
    backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => PostShareSheet(isDark: isDark),
  );
}
