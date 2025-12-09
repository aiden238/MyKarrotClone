import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';

/// LocationSelector - 위치 선택 위젯
/// 
/// AppBar 타이틀에서 사용되는 위치 선택 드롭다운
class LocationSelector extends StatelessWidget {
  final String currentLocation;
  final VoidCallback onTap;

  const LocationSelector({
    Key? key,
    required this.currentLocation,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            currentLocation,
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
    );
  }
}
