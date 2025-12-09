import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../../data/models/user_model.dart';

/// SellerProfile - 판매자 프로필 위젯
/// 
/// ProductDetailScreen에서 사용
class SellerProfile extends StatelessWidget {
  final UserModel seller;
  final VoidCallback? onTap;

  const SellerProfile({
    Key? key,
    required this.seller,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _buildProfileImage(),
            const SizedBox(width: 12),
            Expanded(child: _buildSellerInfo()),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),
        shape: BoxShape.circle,
        image: seller.profileImage != null
            ? DecorationImage(
                image: NetworkImage(seller.profileImage!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: seller.profileImage == null
          ? const Icon(Icons.person, color: Color(0xFF9CA3AF), size: 28)
          : null,
    );
  }

  Widget _buildSellerInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              seller.displayName ?? '사용자',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              seller.location,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _buildMannerTemperature(),
      ],
    );
  }

  Widget _buildMannerTemperature() {
    final temp = seller.mannerTemp;
    
    return Row(
      children: [
        const Text(
          '매너온도',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 80,
          height: 8,
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: temp / 100,
            child: Container(
              decoration: BoxDecoration(
                color: _getMannerColor(temp),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '${temp.toStringAsFixed(1)}°C',
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF374151),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getMannerColor(double temp) {
    if (temp >= 40) return KarrotColors.primary;
    if (temp >= 30) return KarrotColors.primaryGradientEnd;
    return const Color(0xFF6B7280);
  }
}
