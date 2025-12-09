import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'config/supabase_config.dart';
import 'presentation/screens/auth/splash_screen.dart';
import 'presentation/screens/home/home_screen_refactored.dart';
import 'presentation/screens/community/community_screen.dart';
import 'presentation/screens/nearby/nearby_screen.dart';
import 'presentation/screens/chat/chat_list_screen.dart';
import 'presentation/screens/profile/my_karrot_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Intl 한국어 로케일 초기화
  await initializeDateFormatting('ko_KR', null);
  
  try {
    // .env 파일 로드
    await dotenv.load(fileName: ".env");
    
    // Supabase 초기화
    final supabaseUrl = dotenv.env['SUPABASE_URL'];
    final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY'];
    
    if (supabaseUrl != null && 
        supabaseAnonKey != null &&
        supabaseUrl.contains('supabase.co')) {
      await SupabaseConfig.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
      );
      print('✅ Supabase 초기화 완료');
    } else {
      print('⚠️ Supabase 설정이 없습니다. Mock 데이터를 사용합니다.');
    }
  } catch (e) {
    print('⚠️ 초기화 경고: $e');
  }
  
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
      home: const SplashScreen(),
    );
  }
}

class MainNavigator extends StatefulWidget {
  final int initialIndex;
  
  const MainNavigator({super.key, this.initialIndex = 0});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  late int _selectedIndex;

  final List<Widget> _screens = const [
    HomeScreen(),
    CommunityScreen(),
    NearbyScreen(),
    ChatListScreen(),
    MyKarrotScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return _screens[_selectedIndex];
  }
}
