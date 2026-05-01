// ويدجت الهيكل العام المحدث
// ignore_for_file: use_null_aware_elements, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nti_project/core/constants/app_colors.dart';
import 'package:nti_project/core/widgets/custom_backbutton.dart';

class CustomPageLayout extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final List<Widget> slivers;
  final bool showAppBar;

  const CustomPageLayout({
    super.key,
    required this.title,
    this.trailing,
    required this.slivers,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF0F172A), const Color(0xFF1E293B)]
                : [const Color(0xFFE0EAFC).withOpacity(0.6), Colors.white],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              if (showAppBar)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        const CustomBackButton(),
                        const SizedBox(width: 15),
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: isDark ? Colors.white : AppColors.primary,
                          ),
                        ),
                        const Spacer(),
                        if (trailing != null) trailing!,
                      ],
                    ),
                  ),
                ),
              ...slivers,
            ],
          ),
        ),
      ),
    );
  }
}
