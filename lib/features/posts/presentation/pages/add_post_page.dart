import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/core/widgets/post_app_bar.dart';
import 'package:nti_project/core/widgets/post_form_body.dart';
import 'package:nti_project/core/widgets/snack_bar_message.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_cubit.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_state.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomPostAppBar(title: AppStrings.addPost),
      body: BlocListener<AddDeleteUpdateCubit, AddDeleteUpdateState>(
        listener: (context, state) {
          if (state is SuccessState) {
            SnackBarMessage.showSuccessSnackBar(
              message: state.message,
              context: context,
            );
            Navigator.pop(context);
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
          btnText: "Post Now",
          btnIcon: Icons.send_rounded,
          onBtnPressed: () {
            if (titleController.text.isNotEmpty &&
                bodyController.text.isNotEmpty) {
              context.read<AddDeleteUpdateCubit>().addPost(
                PostModel(
                  title: titleController.text,
                  body: bodyController.text,
                  userId: 1,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
