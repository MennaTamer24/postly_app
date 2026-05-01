// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_cubit.dart';

class PostsSearchBar extends StatelessWidget {
  final bool isDark;
  final Size size;

  const PostsSearchBar({super.key, required this.isDark, required this.size});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      pinned: true,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      toolbarHeight: 70,
      title: Container(
        margin: EdgeInsets.symmetric(horizontal: size.width * 0.06),
        height: 50,
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : Colors.white.withOpacity(0.7),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.white.withOpacity(0.3),
          ),
        ),
        child: TextField(
          onChanged: (query) => context.read<PostsCubit>().searchPosts(query),
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: const InputDecoration(
            hintText: "Search posts...",
            hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColors.primary,
              size: 22,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }
}
