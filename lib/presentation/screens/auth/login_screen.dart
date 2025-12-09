import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:my_karrot_clone/config/theme/colors.dart';
import '../../providers/auth_provider.dart';

/// LoginScreen - 당근마켓 로그인 화면
/// 
/// Features:
/// - 중앙 상단 원형 로고 (Gradient)
/// - Google, Apple, Kakao, Naver 소셜 로그인 버튼
/// - 다크 모드 디자인
class LoginScreen extends ConsumerWidget {
  final VoidCallback onLogin;

  const LoginScreen({
    Key? key,
    required this.onLogin,
  }) : super(key: key);

  Future<void> _handleOAuthLogin(
    BuildContext context,
    WidgetRef ref,
    supabase.OAuthProvider provider,
    String providerName,
  ) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$providerName 로그인 진행 중...')),
      );

      final authRepo = ref.read(authRepositoryProvider);
      final success = await authRepo.signInWithOAuth(provider);

      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$providerName 로그인 브라우저로 이동합니다')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$providerName 로그인 실패: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: KarrotColors.backgroundDark,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Section
                _buildLogo(),
                const SizedBox(height: 48),

                // Welcome Text
                _buildWelcomeText(),
                const SizedBox(height: 48),

                // Divider with Text
                _buildDivider(),
                const SizedBox(height: 24),

                // Social Login Buttons
                _buildSocialLoginButtons(context, ref),
                const SizedBox(height: 32),

                // Terms Text
                _buildTermsText(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Logo with Gradient Circle
  Widget _buildLogo() {
    return Container(
      width: 128,
      height: 128,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            KarrotColors.primaryGradientStart,
            KarrotColors.primaryGradientEnd,
          ],
        ),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: KarrotColors.backgroundDark,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  /// Welcome Text Section
  Widget _buildWelcomeText() {
    return Column(
      children: [
        const Text(
          '당신 근처의 반가운 마켓',
          style: TextStyle(
            color: KarrotColors.textWhite,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '중고 거래부터 동네 정보까지,\n지금 이 동네를 선택하고 시작해보세요!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: KarrotColors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  /// Divider with "회원가입 / 로그인" Text
  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: KarrotColors.borderDark,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '회원가입 / 로그인',
            style: TextStyle(
              color: KarrotColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: KarrotColors.borderDark,
          ),
        ),
      ],
    );
  }

  /// Social Login Buttons
  Widget _buildSocialLoginButtons(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Google Login
        _SocialLoginButton(
          label: 'Google로 계속하기',
          backgroundColor: KarrotColors.google,
          textColor: Colors.grey.shade800,
          icon: _buildGoogleIcon(),
          onPressed: () => _handleOAuthLogin(
            context,
            ref,
            supabase.OAuthProvider.google,
            'Google',
          ),
        ),
        const SizedBox(height: 12),

        // Apple Login
        _SocialLoginButton(
          label: 'Apple로 계속하기',
          backgroundColor: KarrotColors.apple,
          textColor: KarrotColors.textWhite,
          borderColor: KarrotColors.borderDark,
          icon: _buildAppleIcon(),
          onPressed: () => _handleOAuthLogin(
            context,
            ref,
            supabase.OAuthProvider.apple,
            'Apple',
          ),
        ),
        const SizedBox(height: 12),

        // Kakao Login
        _SocialLoginButton(
          label: '카카오로 계속하기',
          backgroundColor: KarrotColors.kakao,
          textColor: KarrotColors.kakaoText,
          icon: _buildKakaoIcon(),
          onPressed: () => _handleOAuthLogin(
            context,
            ref,
            supabase.OAuthProvider.kakao,
            'Kakao',
          ),
        ),
        const SizedBox(height: 12),

        // Naver Login
        _SocialLoginButton(
          label: '네이버로 계속하기',
          backgroundColor: KarrotColors.naver,
          textColor: KarrotColors.textWhite,
          icon: _buildNaverIcon(),
          onPressed: () {
            // Naver는 Supabase 기본 지원이 없음
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Naver 로그인은 준비 중입니다')),
            );
            onLogin();
          },
        ),
      ],
    );
  }

  /// Terms Text
  Widget _buildTermsText() {
    return Text(
      'By continuing, you agree to our Terms of Service',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: KarrotColors.textSecondary,
        fontSize: 12,
      ),
    );
  }

  // ============================================================================
  // Social Icons (SVG Paths)
  // ============================================================================

  Widget _buildGoogleIcon() {
    return CustomPaint(
      size: const Size(20, 20),
      painter: _GoogleIconPainter(),
    );
  }

  Widget _buildAppleIcon() {
    return const Icon(
      Icons.apple,
      size: 20,
      color: KarrotColors.textWhite,
    );
  }

  Widget _buildKakaoIcon() {
    return CustomPaint(
      size: const Size(20, 20),
      painter: _KakaoIconPainter(),
    );
  }

  Widget _buildNaverIcon() {
    return CustomPaint(
      size: const Size(20, 20),
      painter: _NaverIconPainter(),
    );
  }
}

// ==============================================================================
// Social Login Button Widget
// ==============================================================================

class _SocialLoginButton extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final Widget icon;
  final VoidCallback onPressed;

  const _SocialLoginButton({
    Key? key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.borderColor,
    required this.icon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==============================================================================
// Custom Icon Painters
// ==============================================================================

class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Blue
    paint.color = const Color(0xFF4285F4);
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.98, size.height * 0.5113)
        ..lineTo(size.width * 0.5, size.height * 0.5113)
        ..lineTo(size.width * 0.5, size.height * 0.7047),
      paint,
    );

    // Green
    paint.color = const Color(0xFF34A853);
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.5, size.height)
        ..lineTo(size.width * 0.7691, size.height * 0.8788),
      paint,
    );

    // Yellow
    paint.color = const Color(0xFFFBBC05);
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.22025, size.height * 0.595),
      paint,
    );

    // Red
    paint.color = const Color(0xFFEA4335);
    canvas.drawPath(
      Path()
        ..moveTo(size.width * 0.5, size.height * 0.19885),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _KakaoIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF191919)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.5, 0)
      ..cubicTo(
        size.width * 0.2239, 0,
        0, size.height * 0.1745,
        0, size.height * 0.39,
      )
      ..cubicTo(
        0, size.height * 0.5315,
        size.width * 0.0945, size.height * 0.6555,
        size.width * 0.2355, size.height * 0.7345,
      )
      ..lineTo(size.width * 0.174, size.height * 0.958)
      ..cubicTo(
        size.width * 0.1695, size.height * 0.9755,
        size.width * 0.189, size.height,
        size.width * 0.2035, size.height * 0.9825,
      )
      ..lineTo(size.width * 0.467, size.height * 0.8065)
      ..cubicTo(
        size.width * 0.478, size.height * 0.8095,
        size.width * 0.489, size.height * 0.811,
        size.width * 0.5, size.height * 0.811,
      )
      ..cubicTo(
        size.width * 0.7761, size.height * 0.811,
        size.width, size.height * 0.6365,
        size.width, size.height * 0.39,
      )
      ..cubicTo(size.width, size.height * 0.1745, size.width * 0.7761, 0, size.width * 0.5, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NaverIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = KarrotColors.textWhite
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.68, size.height * 0.54)
      ..lineTo(size.width * 0.32, 0)
      ..lineTo(0, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width * 0.32, size.height)
      ..lineTo(size.width * 0.32, size.height * 0.46)
      ..lineTo(size.width * 0.68, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 0)
      ..lineTo(size.width * 0.68, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
