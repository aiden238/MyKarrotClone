import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../chat/chat_room_screen.dart';

/// 상품 상세 화면
/// Hero 애니메이션, 이미지 갤러리, 판매자 프로필, 액션 버튼 포함
class ProductDetailScreen extends StatefulWidget {
  final String productId;
  final String? heroTag; // Hero 애니메이션용

  const ProductDetailScreen({
    Key? key,
    required this.productId,
    this.heroTag,
  }) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  bool _isLiked = false;

  // TODO: Supabase에서 상품 정보 로드
  final _mockProduct = {
    'id': '1',
    'title': '아이폰 13 프로 256GB',
    'price': 900000,
    'description': '안녕하세요!\n\n직거래 희망하고요\n상태 좋고 사용감 거의 없습니다.\n편하게 연락 주세요!',
    'location': '역삼동',
    'timeAgo': '3시간 전',
    'views': 128,
    'likes': 15,
    'chats': 8,
    'images': [
      'https://images.unsplash.com/photo-1632661674596-df8be070a5c5?w=800&h=800&fit=crop',
      'https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?w=800&h=800&fit=crop',
    ],
    'seller': {
      'name': '판매자123',
      'location': '역삼동',
      'mannerTemp': 36.5,
    }
  };

  @override
  Widget build(BuildContext context) {
    final product = _mockProduct;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // AppBar with transparent background
          _buildSliverAppBar(product),

          // Scrollable Content
          SliverList(
            delegate: SliverChildListDelegate([
              // Seller Profile
              _buildSellerProfile(product['seller'] as Map<String, dynamic>),

              const Divider(height: 1, thickness: 1, color: Color(0xFFF1F3F5)),

              // Product Info
              _buildProductInfo(product),

              const Divider(height: 8, thickness: 8, color: Color(0xFFF1F3F5)),

              // More from Seller
              _buildMoreFromSeller(),

              const SizedBox(height: 80), // Bottom bar 여유 공간
            ]),
          ),
        ],
      ),

      // Bottom Action Bar
      bottomNavigationBar: _buildBottomBar(product),
    );
  }

  /// SliverAppBar with Hero Image
  Widget _buildSliverAppBar(Map<String, dynamic> product) {
    final images = product['images'] as List<String>;

    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.width, // 정사각형 이미지
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {
              // TODO: 공유 기능
            },
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {
              // TODO: 더보기 메뉴
            },
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: widget.heroTag != null
            ? Hero(
                tag: widget.heroTag!,
                child: _buildImageGallery(images),
              )
            : _buildImageGallery(images),
      ),
    );
  }

  /// Image Gallery (PageView)
  Widget _buildImageGallery(List<String> images) {
    return Container(
      color: const Color(0xFFF1F3F5),
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Image.network(
            images[index],
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFF1F3F5),
                child: const Icon(Icons.image, size: 80, color: Colors.grey),
              );
            },
          );
        },
      ),
    );
  }

  /// Seller Profile Section
  Widget _buildSellerProfile(Map<String, dynamic> seller) {
    final mannerTemp = seller['mannerTemp'] as double;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: Color(0xFFE5E7EB),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Color(0xFF9CA3AF), size: 28),
          ),

          const SizedBox(width: 12),

          // Seller Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      seller['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      seller['location'],
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Manner Temperature
                Row(
                  children: [
                    const Text(
                      '매너온도',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Temperature Bar
                    Container(
                      width: 80,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: mannerTemp / 100,
                        child: Container(
                          decoration: BoxDecoration(
                            color: _getMannerColor(mannerTemp),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      '${mannerTemp.toStringAsFixed(1)}°C',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF374151),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Manner Temperature Color
  Color _getMannerColor(double temp) {
    if (temp >= 40) return KarrotColors.primary;
    if (temp >= 30) return KarrotColors.primaryGradientEnd;
    return const Color(0xFF6B7280);
  }

  /// Product Info Section
  Widget _buildProductInfo(Map<String, dynamic> product) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            product['title'],
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          // Location & Time
          Text(
            '${product['location']} · ${product['timeAgo']}',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
            ),
          ),

          const SizedBox(height: 16),

          // Description
          Text(
            product['description'],
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF374151),
              height: 1.6,
            ),
          ),

          const SizedBox(height: 16),

          // Views
          Text(
            '조회 ${product['views']}',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }

  /// More from Seller Section
  Widget _buildMoreFromSeller() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '판매자님의 다른 상품',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              _buildOtherProductItem(
                'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400&h=400&fit=crop',
              ),
              const SizedBox(width: 12),
              _buildOtherProductItem(
                'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=400&fit=crop',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOtherProductItem(String imageUrl) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFF1F3F5),
                child: const Icon(Icons.image, size: 48, color: Colors.grey),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Bottom Action Bar
  Widget _buildBottomBar(Map<String, dynamic> product) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SafeArea(
        child: Row(
          children: [
            // Like Button
            IconButton(
              icon: Icon(
                _isLiked ? Icons.favorite : Icons.favorite_border,
                color: _isLiked ? KarrotColors.primary : const Color(0xFF9CA3AF),
                size: 28,
              ),
              onPressed: () {
                setState(() {
                  _isLiked = !_isLiked;
                });
                // TODO: Supabase에 좋아요 저장
              },
            ),

            // Divider
            Container(
              width: 1,
              height: 32,
              color: const Color(0xFFE5E7EB),
              margin: const EdgeInsets.symmetric(horizontal: 8),
            ),

            // Price
            Expanded(
              child: Text(
                _formatPrice(product['price']),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // Chat Button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatRoomScreen(
                      chatRoomId: 'demo_chat_${widget.productId}',
                      contactName: '판매자123',
                      contactLocation: '역삼동',
                      product: _mockProduct,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: KarrotColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                '채팅하기',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    if (price >= 10000) {
      int man = price ~/ 10000;
      int remainder = price % 10000;
      if (remainder == 0) {
        return '$man만원';
      } else {
        return '$man만 ${remainder ~/ 1000}천원';
      }
    }
    return '$price원';
  }
}
