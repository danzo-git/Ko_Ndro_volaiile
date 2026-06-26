import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = 'splash';
  static const String routePath = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    // Navigation automatique après 2.5 secondes
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) context.goNamed('connexion');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryGreen,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Logo ────────────────────────────────────────
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: _KondroLogoIcon(size: 72),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ── Nom de la marque ────────────────────────────
                  const Text(
                    'KONDRO',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                    ),
                  ),
                  const Text(
                    'VOLAILLE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 6,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Divider ─────────────────────────────────────
                  Container(
                    width: 48,
                    height: 2,
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                  const SizedBox(height: 20),

                  // ── Tagline ─────────────────────────────────────
                  const Text(
                    'La volaille fraîche,',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const Text(
                    'livrée chez vous',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Widget logo poule stylisé ────────────────────────────────────────────────
class _KondroLogoIcon extends StatelessWidget {
  const _KondroLogoIcon({this.size = 64});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.egg_alt_rounded,
      size: size,
      color: Colors.white,
    );
  }
}
