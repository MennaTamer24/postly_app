import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_cubit.dart';
import 'package:nti_project/core/widgets/custom_page_layout.dart';
import 'package:nti_project/features/posts/presentation/widgets/favorite/eempty_favorites_view.dart';
import 'package:nti_project/core/widgets/post_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<PostsCubit>().favoritePosts;

    return CustomPageLayout(
      title: "Favorites",
      trailing: const CircleAvatar(
        radius: 22,
        backgroundColor: AppColors.primary,
        child: Icon(Icons.favorite, color: Colors.white, size: 20),
      ),
      slivers: [
        favorites.isEmpty
            ? const SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyFavoritesView(),
              )
            : SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: PostCard(post: favorites[index]),
                    ),
                    childCount: favorites.length,
                  ),
                ),
              ),
      ],
    );
  }
}
