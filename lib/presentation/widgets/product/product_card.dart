import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/product_model.dart';

/// ProductCard - 상품 카드 위젯 (재사용 가능)
/// 
/// Features:
/// - 상품 이미지 (112x112)
/// - 제목, 위치, 시간
/// - 가격
/// - 좋아요, 채팅 수
class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;

  const ProductCard({
    Key? key,
    required this.product,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            _buildProductImage(),
            
            const SizedBox(width: 16),
            
            // Product Info
            Expanded(
              child: _buildProductInfo(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        product.images.isNotEmpty ? product.images.first : '',
        width: 112,
        height: 112,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 112,
            height: 112,
            color: const Color(0xFFF1F3F5),
            child: const Icon(Icons.image, size: 48, color: Colors.grey),
          );
        },
      ),
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          product.title,
          style: const TextStyle(
            fontSize: 16,
            color: KarrotColors.textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        
        const SizedBox(height: 4),
        
        // Location & Time
        Text(
          '${product.location} · ${product.timeAgo}',
          style: const TextStyle(
            fontSize: 13,
            color: KarrotColors.textSecondary,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Price
        Text(
          _formatPrice(product.price),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: KarrotColors.textPrimary,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Stats (Likes & Chats)
        _buildStats(),
      ],
    );
  }

  Widget _buildStats() {
    return Row(
      children: [
        if (product.likes > 0) ...[
          const Icon(
            Icons.favorite_border,
            size: 16,
            color: KarrotColors.textTertiary,
          ),
          const SizedBox(width: 4),
          Text(
            product.likes.toString(),
            style: const TextStyle(
              fontSize: 13,
              color: KarrotColors.textTertiary,
            ),
          ),
          const SizedBox(width: 12),
        ],
        if (product.chats > 0) ...[
          const Icon(
            Icons.chat_bubble_outline,
            size: 16,
            color: KarrotColors.textTertiary,
          ),
          const SizedBox(width: 4),
          Text(
            product.chats.toString(),
            style: const TextStyle(
              fontSize: 13,
              color: KarrotColors.textTertiary,
            ),
          ),
        ],
      ],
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
