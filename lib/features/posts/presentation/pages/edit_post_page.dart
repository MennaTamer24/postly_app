import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/core/widgets/post_app_bar.dart';
import 'package:nti_project/core/widgets/post_form_body.dart';
import 'package:nti_project/core/widgets/snack_bar_message.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_cubit.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_state.dart';
import 'package:nti_project/features/posts/presentation/pages/posts_page.dart';

class EditPostPage extends StatefulWidget {
  final PostModel post;
  const EditPostPage({super.key, required this.post});

  @override
  State<EditPostPage> createState() => _EditPostPageState();
}

class _EditPostPageState extends State<EditPostPage> {
  late TextEditingController titleController;
  late TextEditingController bodyController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.post.title);
    bodyController = TextEditingController(text: widget.post.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomPostAppBar(title: AppStrings.editPost),
      body: BlocListener<AddDeleteUpdateCubit, AddDeleteUpdateState>(
        listener: (context, state) {
          if (state is SuccessState) {
            SnackBarMessage.showSuccessSnackBar(
              message: state.message,
              context: context,
            );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const PostsPage()),
              (route) => false,
            );
          } else if (state is ErrorState) {
            SnackBarMessage.showErrorSnackBar(
              message: state.message,
              context: context,
            );
          }
        },
        child: PostFormBody(
          titleController: titleController,
          bodyController: bodyController,
          btnText: "Update Post",
          btnIcon: Icons.edit,
          onBtnPressed: () {
            context.read<AddDeleteUpdateCubit>().updatePost(
              PostModel(
                id: widget.post.id,
                userId: widget.post.userId,
                title: titleController.text,
                body: bodyController.text,
              ),
            );
          },
        ),
      ),
    );
  }
}
