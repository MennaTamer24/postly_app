import 'package:flutter/material.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';

class PostDetailCard extends StatelessWidget {
  final PostModel post;
  final bool isDark;
  final Size size;

  const PostDetailCard({
    super.key,
    required this.post,
    required this.isDark,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(size.width * 0.06),
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.1) : AppColors.cardBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.2)
                : AppColors.primary.withOpacity(0.03),
            blurRadius: isDark ? 20 : 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            post.title,
            style: TextStyle(
              fontSize: size.width * 0.06,
              fontWeight: FontWeight.w900,
              height: 1.2,
              color: isDark ? Colors.white : const Color(0xFF1D1B20),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            post.body,
            style: TextStyle(
              fontSize: size.width * 0.04,
              color: isDark ? Colors.white70 : AppColors.bodyText,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}
