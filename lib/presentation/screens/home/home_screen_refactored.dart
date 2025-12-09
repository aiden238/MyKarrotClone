import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/product_model.dart';
import '../../widgets/common/home_app_bar.dart';
import '../../widgets/common/location_selector.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../../widgets/product/product_card.dart';
import '../product/product_detail_screen.dart';
import '../product/write_product_screen.dart';
import '../community/community_screen.dart';
import '../nearby/nearby_screen.dart';
import '../chat/chat_list_screen.dart';
import '../profile/my_karrot_screen.dart';

/// HomeScreen - 당근마켓 홈 화면 (OOP 리팩토링)
/// 
/// Single Responsibility: 화면 구성 및 사용자 상호작용만 담당
/// Widgets: ProductCard, LocationSelector, HomeAppBar, CustomBottomNavigationBar로 분리
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentLocation = '역삼동';
  int _selectedIndex = 0;

  // TODO: Riverpod Provider로 대체
  final List<ProductModel> _products = [
    ProductModel(
      id: '1',
      sellerId: 'user1',
      title: '식탁1개 참고만 찾아주다보니 시간이 지나 버렸네요',
      price: 20000,
      location: '역삼동',
      timeAgo: '1분 전',
      images: ['https://images.unsplash.com/photo-1617096200347-cb04ae810b1d?w=400'],
      likes: 12,
      chats: 4,
      views: 128,
      status: 'available',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    ProductModel(
      id: '2',
      sellerId: 'user2',
      title: '아이폰 15 Pro Max 256GB',
      price: 1350000,
      location: '역삼동',
      timeAgo: '3분 전',
      images: ['https://images.unsplash.com/photo-1632661674596-df8be070a5c5?w=400'],
      likes: 28,
      chats: 12,
      views: 456,
      status: 'available',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KarrotColors.backgroundLight,
      appBar: HomeAppBar(
        title: LocationSelector(
          currentLocation: _currentLocation,
          onTap: _showLocationModal,
        ),
        onSearchPressed: _navigateToSearch,
        onNotificationPressed: _navigateToNotifications,
        notificationCount: 0,
      ),
      body: _buildProductList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const WriteProductScreen(),
            ),
          );
          
          if (result != null && result is ProductModel) {
            setState(() {
              _products.insert(0, result);
            });
          }
        },
        backgroundColor: KarrotColors.primary,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        chatBadgeCount: 4,
      ),
    );
  }

  Widget _buildProductList() {
    return ListView.separated(
      itemCount: _products.length,
      separatorBuilder: (context, index) => const Divider(
        height: 1,
        thickness: 1,
        color: Color(0xFFF1F3F5),
      ),
      itemBuilder: (context, index) {
        final product = _products[index];
        return ProductCard(
          product: product,
          onTap: () => _navigateToProductDetail(product.id),
        );
      },
    );
  }

  // FloatingActionButton은 Scaffold에서 직접 정의됨

  // Navigation Methods
  void _showLocationModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('역삼동'),
              onTap: () {
                setState(() => _currentLocation = '역삼동');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('강남동'),
              onTap: () {
                setState(() => _currentLocation = '강남동');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('판교동'),
              onTap: () {
                setState(() => _currentLocation = '판교동');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToSearch() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('검색 기능 준비중입니다')),
    );
  }

  void _navigateToNotifications() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('알림 기능 준비중입니다')),
    );
  }

  void _navigateToProductDetail(String productId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(
          productId: productId,
          heroTag: 'product_$productId',
        ),
      ),
    );
  }

  // 글쓰기 네비게이션은 FloatingActionButton에서 직접 처리

  void _onBottomNavTap(int index) {
    if (index == 0) return; // Already on home
    
    Widget screen;
    switch (index) {
      case 1: // 동네생활
        screen = const CommunityScreen();
        break;
      case 2: // 내근처
        screen = const NearbyScreen();
        break;
      case 3: // 채팅
        screen = const ChatListScreen();
        break;
      case 4: // 나의 당근
        screen = const MyKarrotScreen();
        break;
      default:
        return;
    }
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}
