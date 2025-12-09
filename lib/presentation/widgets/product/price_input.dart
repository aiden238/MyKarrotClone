import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../config/theme/colors.dart';

/// PriceInput - 가격 입력 위젯
/// 
/// 판매하기/나눔하기 토글 및 가격 입력
class PriceInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isFree;
  final ValueChanged<bool> onFreeChanged;

  const PriceInput({
    Key? key,
    required this.controller,
    required this.isFree,
    required this.onFreeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '가격',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          
          // Toggle Buttons
          Row(
            children: [
              _buildToggleButton('판매하기', !isFree, () => onFreeChanged(false)),
              const SizedBox(width: 8),
              _buildToggleButton('나눔하기', isFree, () => onFreeChanged(true)),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Price Input
          Row(
            children: [
              const Text(
                '₩',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: '가격을 입력하세요',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  enabled: !isFree,
                ),
              ),
              const Icon(
                Icons.chevron_right,
                size: 20,
                color: Color(0xFF9CA3AF),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected ? KarrotColors.primary : const Color(0xFFD1D5DB),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? KarrotColors.primary : const Color(0xFF6B7280),
          ),
        ),
      ),
    );
  }
}
