import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';

/// CustomAppBar - 공통 AppBar 위젯
/// 
/// HomeScreen에서 사용하는 AppBar
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onNotificationPressed;
  final int notificationCount;

  const HomeAppBar({
    Key? key,
    required this.title,
    this.onSearchPressed,
    this.onNotificationPressed,
    this.notificationCount = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: KarrotColors.surface,
      elevation: 0,
      title: title,
      actions: [
        // Search Icon
        IconButton(
          icon: const Icon(Icons.search, color: KarrotColors.textPrimary),
          onPressed: onSearchPressed,
        ),
        
        // Notification Icon with Badge
        Stack(
          children: [
            IconButton(
              icon: const Icon(
                Icons.notifications_none,
                color: KarrotColors.textPrimary,
              ),
              onPressed: onNotificationPressed,
            ),
            if (notificationCount > 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: KarrotColors.error,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    notificationCount > 99 ? '99+' : notificationCount.toString(),
                    style: const TextStyle(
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
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
