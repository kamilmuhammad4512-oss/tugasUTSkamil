import 'package:flutter/material.dart';

import 'shell_screen.dart';
import 'splash_screen.dart';
import 'theme/app_theme.dart';

class GoalPulseApp extends StatefulWidget {
  const GoalPulseApp({super.key});

  @override
  State<GoalPulseApp> createState() => _GoalPulseAppState();
}

class _GoalPulseAppState extends State<GoalPulseApp> {
  bool _isDarkMode = true;
  bool _showHome = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GoalPulse',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _showHome
          ? GoalPulseShell(
              isDarkMode: _isDarkMode,
              onThemeChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
            )
          : SplashScreen(
              onFinished: () {
                if (!mounted) {
                  return;
                }
                setState(() {
                  _showHome = true;
                });
              },
            ),
    );
  }
}
