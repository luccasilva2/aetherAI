import 'package:flutter/material.dart';

import 'src/core/theme/app_theme.dart';
import 'src/features/auth/presentation/auth_page.dart';
import 'src/features/camera/presentation/camera_page.dart';
import 'src/features/chat/presentation/chat_page.dart';
import 'src/features/home/presentation/home_page.dart';

class AetherApp extends StatelessWidget {
  const AetherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aether AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      initialRoute: '/auth',
      routes: {
        '/auth': (context) => const AuthPage(),
        '/home': (context) => const HomePage(),
        '/camera': (context) => const CameraPage(),
        '/chat': (context) => const ChatPage(),
      },
    );
  }
}
