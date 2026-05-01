import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/widgets/post_card.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_cubit.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_state.dart';

class PostsListView extends StatelessWidget {
  const PostsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostsCubit, PostsState>(
      builder: (context, state) {
        if (state is PostsLoading) {
          return const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (state is PostsLoaded) {
          if (state.posts.isEmpty) {
            return const SliverFillRemaining(
              child: Center(
                child: Text(
                  "No results found",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            );
          }
          return SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => PostCard(post: state.posts[index]),
                childCount: state.posts.length,
              ),
            ),
          );
        }
        return const SliverFillRemaining(
          child: Center(child: Text("Something went wrong")),
        );
      },
    );
  }
}
