// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_cubit.dart';
import 'package:nti_project/features/posts/presentation/pages/post_details_page.dart';
import 'package:nti_project/features/posts/presentation/widgets/postCard/post_card_widgets.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isFav = context.watch<PostsCubit>().isFavorite(post);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PostDetailsPage(post: post)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : AppColors.cardBorder,
          ),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            if (isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "4 hours ago",
              style: TextStyle(
                color: isDark ? Colors.white38 : AppColors.greyText,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              post.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: screenWidth * 0.038,
                height: 1.5,
                color: isDark ? Colors.white70 : AppColors.bodyText,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                    size: 22,
                  ),
                  onPressed: () =>
                      context.read<PostsCubit>().toggleFavorite(post),
                ),
                const SizedBox(width: 5),
                Text(
                  isFav ? "25" : "24",
                  style: TextStyle(
                    color: isDark ? Colors.white60 : AppColors.bodyText,
                  ),
                ),
                const SizedBox(width: 15),
                Icon(
                  Icons.chat_bubble_outline,
                  size: 20,
                  color: isDark ? Colors.white38 : AppColors.greyText,
                ),
                const SizedBox(width: 5),
                Text(
                  "8",
                  style: TextStyle(
                    color: isDark ? Colors.white60 : AppColors.bodyText,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => showPostShareOptions(context),
                  child: Icon(
                    Icons.share_outlined,
                    size: 20,
                    color: isDark ? Colors.white38 : AppColors.greyText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
