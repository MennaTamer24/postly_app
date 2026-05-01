import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/core/widgets/custom_page_layout.dart';
import 'package:nti_project/core/widgets/snack_bar_message.dart';
import 'package:nti_project/features/posts/data/models/post_model.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_cubit.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_state.dart';
import 'package:nti_project/features/posts/presentation/widgets/detailds/post_detail_card.dart';
import 'package:nti_project/features/posts/presentation/widgets/detailds/post_details_actions.dart';
import 'package:nti_project/features/posts/presentation/widgets/detailds/post_details_header.dart';

class PostDetailsPage extends StatelessWidget {
  final PostModel post;
  const PostDetailsPage({super.key, required this.post});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<AddDeleteUpdateCubit, AddDeleteUpdateState>(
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
      child: CustomPageLayout(
        title: AppStrings.appName.toLowerCase(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.06,
              vertical: 20,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                PostDetailsHeader(isDark: isDark, size: size),
                SizedBox(height: size.height * 0.03),
                PostDetailCard(post: post, isDark: isDark, size: size),
                SizedBox(height: size.height * 0.05),
                PostDetailsActions(post: post, isDark: isDark, size: size),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
