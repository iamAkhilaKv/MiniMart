import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:minimart/core/theme/app_theme.dart';
import 'package:minimart/features/onBoard/screens/splash_screen.dart';
class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiniMart',
      theme:AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: SplashScreen(),
    );
  }
}

