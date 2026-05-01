import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/features/posts/data/api/post_api.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'add_delete_update_state.dart';

class AddDeleteUpdateCubit extends Cubit<AddDeleteUpdateState> {
  final PostApi api;

  AddDeleteUpdateCubit(this.api) : super(InitialState());

  Future<void> addPost(PostModel post) async {
    emit(LoadingState());
    try {
      await api.addPost(post);
      emit(SuccessState(AppStrings.postAdded));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }

  Future<void> updatePost(PostModel post) async {
    emit(LoadingState());

    try {
      await api.updatePost(post);
      emit(SuccessState(AppStrings.postUpdated));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }

  Future<void> deletePost(int id) async {
    emit(LoadingState());

    try {
      await api.deletePost(id);
      emit(SuccessState(AppStrings.postDeleted));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}
