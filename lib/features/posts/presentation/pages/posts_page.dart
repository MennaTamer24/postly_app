import 'package:flutter/material.dart';
import 'package:nti_project/core/widgets/custom_page_layout.dart';
import 'package:nti_project/core/widgets/posts_search_bar.dart';
import 'package:nti_project/features/posts/presentation/widgets/postsPage/add_post_fab.dart';
import 'package:nti_project/features/posts/presentation/widgets/postsPage/header_posts_page.dart';
import 'package:nti_project/features/posts/presentation/widgets/postsPage/posts_list_view.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      floatingActionButton: const AddPostFAB(),
      body: CustomPageLayout(
        showAppBar: false,
        title: "",
        slivers: [
          PostsHeaderActions(isDark: isDark, size: size),

          PostsSearchBar(isDark: isDark, size: size),

          const PostsListView(),
        ],
      ),
    );
  }
}
