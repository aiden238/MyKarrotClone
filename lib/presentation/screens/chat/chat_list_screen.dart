import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import 'chat_room_screen.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../home/home_screen_refactored.dart';
import '../community/community_screen.dart';
import '../nearby/nearby_screen.dart';
import '../profile/my_karrot_screen.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<ChatPreview> _chats = [
    ChatPreview(
      userName: '김당근',
      userLocation: '역삼동',
      lastMessage: '네 좋아요! 내일 2시에 역삼역에서 만나요',
      timeAgo: '10분 전',
      unreadCount: 2,
      productTitle: '아이폰 15 Pro Max',
      productPrice: '1,350,000원',
      hasProductImage: true,
    ),
    ChatPreview(
      userName: '이당근',
      userLocation: '강남동',
      lastMessage: '아직 판매중이신가요?',
      timeAgo: '1시간 전',
      unreadCount: 1,
      productTitle: '식탁',
      productPrice: '20,000원',
      hasProductImage: true,
    ),
    ChatPreview(
      userName: '박당근',
      userLocation: '삼성동',
      lastMessage: '사진 더 보내주실 수 있나요?',
      timeAgo: '2시간 전',
      unreadCount: 0,
      productTitle: '노트북',
      productPrice: '500,000원',
      hasProductImage: true,
    ),
    ChatPreview(
      userName: '최당근',
      userLocation: '역삼동',
      lastMessage: '감사합니다!',
      timeAgo: '어제',
      unreadCount: 0,
      productTitle: '자전거',
      productPrice: '150,000원',
      hasProductImage: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          '채팅',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: KarrotColors.primary,
          indicatorWeight: 2,
          labelColor: Colors.black,
          unselectedLabelColor: const Color(0xFF999999),
          labelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          tabs: const [
            Tab(text: '채팅'),
            Tab(text: '모임'),
            Tab(text: 'AI 채팅'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 채팅 탭
          _chats.isEmpty
              ? _buildEmptyState()
              : ListView.separated(
                  itemCount: _chats.length,
                  separatorBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(left: 76),
                    child: const Divider(
                      height: 1,
                      color: Color(0xFFF0F0F0),
                    ),
                  ),
                  itemBuilder: (context, index) {
                    final chat = _chats[index];
                    return _ChatListItem(chat: chat);
                  },
                ),
          // 모임 탭
          _buildEmptyState(message: '참여한 모임이 없어요'),
          // AI 채팅 탭
          _buildEmptyState(message: 'AI 채팅을 시작해보세요'),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: 3,
        onTap: _onBottomNavTap,
      ),
    );
  }

  void _onBottomNavTap(int index) {
    if (index == 3) return; // Already on chat
    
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
      case 4:
        screen = const MyKarrotScreen();
        break;
      default:
        return;
    }
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  Widget _buildEmptyState({String message = '아직 채팅이 없어요'}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.chat_bubble_outline,
            size: 80,
            color: Color(0xFFCCCCCC),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF999999),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatListItem extends StatelessWidget {
  final ChatPreview chat;

  const _ChatListItem({required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatRoomScreen(
              chatRoomId: 'chat_${chat.userName}',
              contactName: chat.userName,
              contactLocation: chat.userLocation,
              product: null,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Profile image
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFF5F5F5),
              child: Text(
                chat.userName[0],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: KarrotColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        chat.userName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        chat.userLocation,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat.lastMessage,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Right side (product image + time + badge)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (chat.hasProductImage)
                  Container(
                    width: 48,
                    height: 48,
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.image,
                      color: Color(0xFFCCCCCC),
                      size: 24,
                    ),
                  ),
                Text(
                  chat.timeAgo,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF999999),
                  ),
                ),
                if (chat.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: KarrotColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(minWidth: 20),
                    child: Text(
                      chat.unreadCount > 99 ? '99+' : '${chat.unreadCount}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChatPreview {
  final String userName;
  final String userLocation;
  final String lastMessage;
  final String timeAgo;
  final int unreadCount;
  final String productTitle;
  final String productPrice;
  final bool hasProductImage;

  ChatPreview({
    required this.userName,
    required this.userLocation,
    required this.lastMessage,
    required this.timeAgo,
    required this.unreadCount,
    required this.productTitle,
    required this.productPrice,
    required this.hasProductImage,
  });
}
