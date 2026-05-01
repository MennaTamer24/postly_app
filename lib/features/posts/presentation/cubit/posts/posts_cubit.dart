import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/features/posts/data/api/post_api.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_state.dart';

class PostsCubit extends Cubit<PostsState> {
  final PostApi api;

  List<PostModel> allPosts = [];

  List<PostModel> favoritePosts = [];
  PostsCubit(this.api) : super(PostsInitial());

  Future<void> getPosts() async {
    emit(PostsLoading());
    try {
      final List<PostModel> posts = await api.getAllPosts();
      allPosts = posts;
      emit(PostsLoaded(posts));
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  void searchPosts(String query) {
    if (query.isEmpty) {
      emit(PostsLoaded(allPosts));
    } else {
      final filteredList = allPosts.where((post) {
        final titleLower = post.title.toLowerCase();
        final bodyLower = post.body.toLowerCase();
        final searchLower = query.toLowerCase();

        return titleLower.contains(searchLower) ||
            bodyLower.contains(searchLower);
      }).toList();
      emit(PostsLoaded(filteredList));
    }
  }

  void toggleFavorite(PostModel post) {
    final isExist = favoritePosts.any((p) => p.id == post.id);
    if (isExist) {
      favoritePosts.removeWhere((p) => p.id == post.id);
    } else {
      favoritePosts.add(post);
    }
    emit(
      PostsLoaded(
        state is PostsLoaded ? (state as PostsLoaded).posts : allPosts,
      ),
    );
  }

  bool isFavorite(PostModel post) {
    return favoritePosts.any((p) => p.id == post.id);
  }
}
