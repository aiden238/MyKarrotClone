import 'package:flutter/material.dart';
import 'package:my_karrot_clone/config/theme/colors.dart';
import 'package:my_karrot_clone/data/models/product_model.dart';

/// HomeScreen - 당근마켓 홈 화면
/// 
/// Features:
/// - 상단 AppBar (위치 선택, 검색, 알림)
/// - 상품 리스트 (이미지, 제목, 가격, 좋아요, 채팅)
/// - 하단 FloatingActionButton (상품 등록)
/// - 하단 네비게이션 바 (5개 탭)
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentLocation = '역삼동';
  int _selectedIndex = 0;
  bool _showLocationSelector = false;

  // Mock Data - 실제로는 Supabase에서 가져옴
  final List<ProductModel> _products = [
    ProductModel(
      id: '1',
      sellerId: 'user1',
      title: '식탁1개 참고만 찾아주다보니 시간이 지나 버렸네요',
      price: 20000,
      location: '역삼동',
      timeAgo: '1분 전',
      images: ['https://via.placeholder.com/400'],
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
      images: ['https://via.placeholder.com/400'],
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
      appBar: _buildAppBar(),
      body: _buildProductList(),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  /// AppBar with Location, Search, and Notifications
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: KarrotColors.surface,
      elevation: 0,
      title: GestureDetector(
        onTap: () => setState(() => _showLocationSelector = true),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _currentLocation,
              style: const TextStyle(
                color: KarrotColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down,
              color: KarrotColors.textSecondary,
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: KarrotColors.textPrimary),
          onPressed: () {
            // TODO: 검색 화면 이동
          },
        ),
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: KarrotColors.textPrimary),
              onPressed: () {
                // TODO: 알림 화면 이동
              },
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: KarrotColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  /// Product List
  Widget _buildProductList() {
    return ListView.separated(
      itemCount: _products.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final product = _products[index];
        return _ProductItem(product: product);
      },
    );
  }

  /// Floating Action Button for Writing Product
  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () {
        // TODO: 상품 등록 화면 이동
      },
      backgroundColor: KarrotColors.primary,
      child: const Icon(Icons.add, size: 28, color: Colors.white),
    );
  }

  /// Bottom Navigation Bar
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: KarrotColors.primary,
      unselectedItemColor: KarrotColors.textSecondary,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: '홈',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.people_outline),
          label: '동네생활',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.location_on_outlined),
          label: '내 근처',
        ),
        BottomNavigationBarItem(
          icon: Stack(
            children: [
              const Icon(Icons.chat_bubble_outline),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: KarrotColors.primary,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '4',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          label: '채팅',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: '나의 당근',
        ),
      ],
    );
  }
}

// ==============================================================================
// Product Item Widget
// ==============================================================================

class _ProductItem extends StatelessWidget {
  final ProductModel product;

  const _ProductItem({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // TODO: 상품 상세 화면 이동
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                product.images?.first ?? 'https://via.placeholder.com/112',
                width: 112,
                height: 112,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 112,
                    height: 112,
                    color: Colors.grey[200],
                    child: const Icon(Icons.image, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),

            // Product Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      color: KarrotColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Location & Time
                  Text(
                    '${product.location} • ${product.timeAgo}',
                    style: TextStyle(
                      fontSize: 12,
                      color: KarrotColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Price
                  Text(
                    '${_formatPrice(product.price)}원',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: KarrotColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Stats (Likes & Chats)
                  Row(
                    children: [
                      const Icon(
                        Icons.favorite_border,
                        size: 16,
                        color: KarrotColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${product.likes}',
                        style: TextStyle(
                          fontSize: 12,
                          color: KarrotColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (product.chats > 0) ...[
                        const Icon(
                          Icons.chat_bubble_outline,
                          size: 16,
                          color: KarrotColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${product.chats}',
                          style: TextStyle(
                            fontSize: 12,
                            color: KarrotColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    if (price >= 10000) {
      return '${(price / 10000).toStringAsFixed(0)}만';
    }
    return price.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
