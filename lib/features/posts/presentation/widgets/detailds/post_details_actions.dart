import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_cubit.dart';
import 'package:nti_project/features/posts/presentation/pages/edit_post_page.dart';
import 'package:nti_project/features/posts/presentation/widgets/detailds/action_tile.dart';

class PostDetailsActions extends StatelessWidget {
  final PostModel post;
  final bool isDark;
  final Size size;

  const PostDetailsActions({
    super.key,
    required this.post,
    required this.isDark,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.managementActions,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white38 : AppColors.greyText,
            fontSize: size.width * 0.032,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 20),
        ActionTile(
          label: AppStrings.editPost,
          sub: AppStrings.editSub,
          icon: Icons.edit_note_rounded,
          color: AppColors.primary,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditPostPage(post: post)),
          ),
        ),
        SizedBox(height: size.height * 0.015),
        ActionTile(
          label: AppStrings.deletePost,
          sub: AppStrings.deleteSub,
          icon: Icons.delete_forever_rounded,
          color: AppColors.error,
          onTap: () =>
              context.read<AddDeleteUpdateCubit>().deletePost(post.id!),
        ),
      ],
    );
  }
}
