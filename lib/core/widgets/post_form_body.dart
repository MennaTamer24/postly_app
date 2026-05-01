// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/core/constants/app_strings.dart';
import 'package:nti_project/core/widgets/post_field_container.dart';
import 'package:nti_project/core/widgets/post_submit_button.dart';

class PostFormBody extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController bodyController;
  final String btnText;
  final IconData btnIcon;
  final VoidCallback onBtnPressed;

  const PostFormBody({
    super.key,
    required this.titleController,
    required this.bodyController,
    required this.btnText,
    required this.btnIcon,
    required this.onBtnPressed,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF0F172A), const Color(0xFF1E293B)]
              : [AppColors.background, AppColors.primary.withOpacity(0.08)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.06),
          child: Column(
            children: [
              PostFieldContainer(
                child: TextField(
                  controller: titleController,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.titleHint,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: PostFieldContainer(
                  child: TextField(
                    controller: bodyController,
                    maxLines: null,
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                    decoration: const InputDecoration(
                      hintText: AppStrings.contentHint,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              PostSubmitButton(
                text: btnText,
                icon: btnIcon,
                onPressed: onBtnPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
