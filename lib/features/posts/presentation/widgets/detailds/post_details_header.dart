// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nti_project/core/constants/app_colors.dart';

class PostDetailsHeader extends StatelessWidget {
  final bool isDark;
  final Size size;

  const PostDetailsHeader({
    super.key,
    required this.isDark,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CustomTag(
          label: "Innovation",
          bgColor: isDark
              ? AppColors.primary.withOpacity(0.15)
              : const Color(0xFFE0EAFC),
          textColor: AppColors.primary,
          size: size,
        ),
        const SizedBox(width: 8),
        _CustomTag(
          label: "Trends",
          bgColor: isDark
              ? Colors.orange.withOpacity(0.15)
              : const Color(0xFFFFEBDD),
          textColor: const Color(0xFFFF8C00),
          size: size,
        ),
        const Spacer(),
        Icon(
          Icons.access_time_filled_rounded,
          color: isDark ? Colors.white24 : AppColors.greyText,
          size: size.width * 0.035,
        ),
        const SizedBox(width: 5),
        Text(
          "2h ago",
          style: TextStyle(
            color: isDark ? Colors.white24 : AppColors.greyText,
            fontSize: size.width * 0.03,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _CustomTag extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;
  final Size size;

  const _CustomTag({
    required this.label,
    required this.bgColor,
    required this.textColor,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.03, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: textColor.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: size.width * 0.03,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
