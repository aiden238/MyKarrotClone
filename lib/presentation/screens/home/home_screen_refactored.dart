import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/product_model.dart';
import '../../widgets/common/home_app_bar.dart';
import '../../widgets/common/location_selector.dart';
import '../../widgets/common/custom_bottom_navigation_bar.dart';
import '../../widgets/product/product_card.dart';
import '../../providers/product_provider.dart';
import '../product/product_detail_screen.dart';
import '../product/write_product_screen.dart';
import '../community/community_screen.dart';
import '../nearby/nearby_screen.dart';
import '../chat/chat_list_screen.dart';
import '../profile/my_karrot_screen.dart';

/// HomeScreen - 당근마켓 홈 화면 (Supabase 연동)
/// 
/// Riverpod Provider로 상품 데이터 관리
/// Widgets: ProductCard, LocationSelector, HomeAppBar, CustomBottomNavigationBar로 분리
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _currentLocation = '역삼동';
  int _selectedIndex = 0;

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
            // Supabase에 상품 추가
            try {
              await ref.read(productListProvider(_currentLocation).notifier).addProduct(result);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('상품이 등록되었습니다')),
                );
              }
            } catch (e) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('상품 등록 실패: $e')),
                );
              }
            }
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
    final productsAsync = ref.watch(productListProvider(_currentLocation));

    return productsAsync.when(
      data: (products) {
        if (products.isEmpty) {
          return const Center(
            child: Text(
              '이 지역에 등록된 상품이 없습니다',
              style: TextStyle(color: Colors.grey),
            ),
          );
        }
        
        return RefreshIndicator(
          onRefresh: () async {
            await ref.read(productListProvider(_currentLocation).notifier).refresh();
          },
          child: ListView.separated(
            itemCount: products.length,
            separatorBuilder: (context, index) => const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFF1F3F5),
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                onTap: () => _navigateToProductDetail(product.id),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('오류가 발생했습니다: $error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(productListProvider(_currentLocation));
              },
              child: const Text('다시 시도'),
            ),
          ],
        ),
      ),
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
