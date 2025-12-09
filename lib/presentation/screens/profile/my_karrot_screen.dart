import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../home/home_screen_refactored.dart';
import '../community/community_screen.dart';
import '../nearby/nearby_screen.dart';
import '../chat/chat_list_screen.dart';

class MyKarrotScreen extends StatefulWidget {
  const MyKarrotScreen({super.key});

  @override
  State<MyKarrotScreen> createState() => _MyKarrotScreenState();
}

class _MyKarrotScreenState extends State<MyKarrotScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          '나의 당근',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
          ),
        ],
      ),
      body: ListView(
        children: [
          // Profile section
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Profile image
                CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color(0xFFF5F5F5),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: Color(0xFFCCCCCC),
                  ),
                ),
                const SizedBox(width: 16),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '당근유저',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '역삼동',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF666666),
                        ),
                      ),
                    ],
                  ),
                ),
                // Edit button
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    '프로필 수정',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          // Stats section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  icon: Icons.sentiment_satisfied,
                  label: '매너온도',
                  value: '36.5°C',
                  valueColor: KarrotColors.primary,
                  iconColor: KarrotColors.primary,
                ),
                _buildStatItem(
                  icon: Icons.refresh,
                  label: '재거래희망률',
                  value: '0%',
                  valueColor: Colors.black,
                ),
                _buildStatItem(
                  icon: Icons.message_outlined,
                  label: '응답률',
                  value: '-',
                  valueColor: Colors.black,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0), thickness: 8),
          // Menu sections
          _buildMenuSection(
            title: '나의 거래',
            items: [
              _MenuItem(
                icon: Icons.receipt_outlined,
                title: '판매내역',
                onTap: () {},
              ),
              _MenuItem(
                icon: Icons.shopping_bag_outlined,
                title: '구매내역',
                onTap: () {},
              ),
              _MenuItem(
                icon: Icons.favorite_border,
                title: '관심목록',
                onTap: () {},
              ),
            ],
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0), thickness: 8),
          _buildMenuSection(
            title: '나의 활동',
            items: [
              _MenuItem(
                icon: Icons.article_outlined,
                title: '내 동네생활',
                onTap: () {},
              ),
              _MenuItem(
                icon: Icons.rate_review_outlined,
                title: '내 리뷰',
                onTap: () {},
              ),
            ],
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0), thickness: 8),
          _buildMenuSection(
            title: '기타',
            items: [
              _MenuItem(
                icon: Icons.monetization_on_outlined,
                title: '당근페이',
                onTap: () {},
              ),
              _MenuItem(
                icon: Icons.help_outline,
                title: '자주 묻는 질문',
                onTap: () {},
              ),
              _MenuItem(
                icon: Icons.info_outline,
                title: '앱 정보',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 4,
        onTap: _onBottomNavTap,
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == 4) return; // Already on my karrot
    
    Widget screen;
    switch (index) {
      case 0:
        screen = const HomeScreen();
        break;
      case 1:
        screen = const CommunityScreen();
        break;
      case 2:
        screen = const NearbyScreen();
        break;
      case 3:
        screen = const ChatListScreen();
        break;
      default:
        return;
    }
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color valueColor,
    Color? iconColor,
  }) {
    return Column(
      children: [
        if (iconColor != null)
          Icon(icon, color: iconColor, size: 24)
        else
          Icon(icon, color: Colors.black54, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<_MenuItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF999999),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        ...items.map((item) => _buildMenuItem(item)),
      ],
    );
  }

  Widget _buildMenuItem(_MenuItem item) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(item.icon, color: Colors.black, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFCCCCCC),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}
