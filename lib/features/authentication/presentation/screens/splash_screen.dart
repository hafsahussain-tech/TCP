import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';
import 'package:tcp/features/authentication/presentation/providers/auth_providers.dart';
import 'package:tcp/features/authentication/presentation/utils/auth_navigation.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    try {
      final user = await ref.read(getCurrentUserUseCaseProvider).call();

      if (!mounted) return;

      if (user == null) {
        context.go('/welcome');
      } else {
        context.go(homeRouteFor(user));
      }
    } catch (_) {
      if (mounted) {
        context.go('/welcome');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkNavy,
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.darkNavy,
                    AppColors.navy,
                    AppColors.splashBlue,
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: -130,
            right: -100,
            child: Container(
              height: 330,
              width: 330,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blue.withValues(alpha: 0.13),
              ),
            ),
          ),

          Positioned(
            left: -120,
            top: 150,
            child: Container(
              height: 260,
              width: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.06),
              ),
            ),
          ),

          const Positioned.fill(
            child: IgnorePointer(child: CustomPaint(painter: _CityPainter())),
          ),

          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),

                      const Spacer(flex: 2),

                      Container(
                        height: 126,
                        width: 126,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.splashGradientStart,
                              AppColors.splashGradientEnd,
                            ],
                          ),
                          border: Border.all(
                            color: AppColors.accent.withValues(alpha: 0.65),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.blue.withValues(alpha: 0.35),
                              blurRadius: 35,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(
                              Icons.location_on_rounded,
                              size: 94,
                              color: AppColors.white,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: Icon(
                                Icons.directions_car_filled_rounded,
                                size: 39,
                                color: AppColors.navy,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'TCP',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 54,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 5,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Track. Connect. Predict.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 42),

                      const _AnimatedCar(),

                      const SizedBox(height: 18),

                      Container(
                        height: 3,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: const LinearGradient(
                            colors: [
                              Colors.transparent,
                              AppColors.accent,
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),

                      const Spacer(flex: 2),

                      const Text(
                        'Travel Together,',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      const Text(
                        'Reach Together',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      const SizedBox(height: 38),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedCar extends StatefulWidget {
  const _AnimatedCar();

  @override
  State<_AnimatedCar> createState() => _AnimatedCarState();
}

class _AnimatedCarState extends State<_AnimatedCar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _position;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _position = Tween<double>(
      begin: -0.85,
      end: 0.85,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 110,
      child: AnimatedBuilder(
        animation: _position,
        builder: (context, child) {
          return Align(alignment: Alignment(_position.value, 0), child: child);
        },
        child: Icon(
          Icons.directions_car_filled_rounded,
          size: 100,
          color: AppColors.white.withValues(alpha: 0.95),
          shadows: const [
            Shadow(color: Colors.black38, blurRadius: 20, offset: Offset(0, 8)),
          ],
        ),
      ),
    );
  }
}

class _CityPainter extends CustomPainter {
  const _CityPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final buildingPaint = Paint()
      ..color = AppColors.splashShadow.withValues(alpha: 0.75);

    final windowPaint = Paint()
      ..color = AppColors.splashGlow.withValues(alpha: 0.35);

    final roadPaint = Paint()
      ..color = AppColors.splashDeepShadow.withValues(alpha: 0.75);

    final roadLinePaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.55)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final buildings = <Rect>[
      Rect.fromLTWH(
        0,
        size.height * 0.76,
        size.width * 0.12,
        size.height * 0.24,
      ),
      Rect.fromLTWH(
        size.width * 0.10,
        size.height * 0.68,
        size.width * 0.10,
        size.height * 0.32,
      ),
      Rect.fromLTWH(
        size.width * 0.21,
        size.height * 0.73,
        size.width * 0.09,
        size.height * 0.27,
      ),
      Rect.fromLTWH(
        size.width * 0.32,
        size.height * 0.65,
        size.width * 0.11,
        size.height * 0.35,
      ),
      Rect.fromLTWH(
        size.width * 0.45,
        size.height * 0.72,
        size.width * 0.10,
        size.height * 0.28,
      ),
      Rect.fromLTWH(
        size.width * 0.58,
        size.height * 0.67,
        size.width * 0.10,
        size.height * 0.33,
      ),
      Rect.fromLTWH(
        size.width * 0.70,
        size.height * 0.74,
        size.width * 0.10,
        size.height * 0.26,
      ),
      Rect.fromLTWH(
        size.width * 0.82,
        size.height * 0.64,
        size.width * 0.12,
        size.height * 0.36,
      ),
      Rect.fromLTWH(
        size.width * 0.94,
        size.height * 0.73,
        size.width * 0.10,
        size.height * 0.27,
      ),
    ];

    for (final building in buildings) {
      canvas.drawRect(building, buildingPaint);

      for (double x = building.left + 7; x < building.right - 4; x += 13) {
        for (double y = building.top + 10; y < building.bottom - 8; y += 17) {
          canvas.drawRect(Rect.fromLTWH(x, y, 4, 6), windowPaint);
        }
      }
    }

    final road = Path()
      ..moveTo(0, size.height * 0.91)
      ..quadraticBezierTo(
        size.width * 0.48,
        size.height * 0.78,
        size.width,
        size.height * 0.91,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(road, roadPaint);

    final roadLine = Path()
      ..moveTo(0, size.height * 0.91)
      ..quadraticBezierTo(
        size.width * 0.48,
        size.height * 0.78,
        size.width,
        size.height * 0.91,
      );

    canvas.drawPath(roadLine, roadLinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
