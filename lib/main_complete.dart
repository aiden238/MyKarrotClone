import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen_refactored.dart';

void main() {
  runApp(const ProviderScope(child: MyKarrotApp()));
}

class MyKarrotApp extends StatelessWidget {
  const MyKarrotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '당근마켓 클론',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF7E36),
        ),
      ),
      // 로그인 화면부터 시작하려면 LoginScreen()으로 변경
      home: const AppNavigator(),
    );
  }
}

/// 앱 네비게이터 - 로그인 상태에 따라 화면 전환
class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  bool _isLoggedIn = true; // TODO: 실제 인증 상태로 변경

  @override
  Widget build(BuildContext context) {
    if (_isLoggedIn) {
      return const HomeScreen();
    } else {
      return LoginScreen(
        onLogin: (provider) {
          setState(() => _isLoggedIn = true);
        },
      );
    }
  }
}
