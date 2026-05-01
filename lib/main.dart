import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nti_project/core/theme/thema_cubit.dart';
import 'package:nti_project/features/posts/data/api/post_api.dart';
import 'package:nti_project/features/posts/presentation/cubit/add_delete_update/add_delete_update_cubit.dart';
import 'package:nti_project/features/posts/presentation/cubit/posts/posts_cubit.dart';
import 'package:nti_project/features/posts/presentation/pages/splash_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  final api = PostApi();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => PostsCubit(api)..getPosts()),
        BlocProvider(create: (_) => AddDeleteUpdateCubit(api)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, currentThemeMode) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Postly',
          themeMode: currentThemeMode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          home: const SplashPage(),
        );
      },
    );
  }
}
