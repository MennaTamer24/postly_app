import 'package:nti_project/core/network/dio_client.dart';
import '../models/post_model.dart';

class PostApi {
  final dio = DioClient.dio;

  Future<List<PostModel>> getAllPosts() async {
    try {
      final res = await dio.get('posts');
      final List list = res.data['posts'];
      return list.map((e) => PostModel.fromJson(e)).toList();
    } catch (e) {
      throw "Failed to load posts";
    }
  }

  Future<void> addPost(PostModel post) async {
    try {
      await dio.post('posts/add', data: post.toJsonForAdd());
    } catch (e) {
      throw "Failed to add post";
    }
  }

  Future<void> updatePost(PostModel post) async {
    try {
      await dio.put('posts/${post.id}', data: post.toJsonForUpdate());
    } catch (e) {
      throw "Failed to update post";
    }
  }

  Future<void> deletePost(int id) async {
    try {
      await dio.delete('posts/$id');
    } catch (e) {
      throw "Failed to delete post";
    }
  }
}
