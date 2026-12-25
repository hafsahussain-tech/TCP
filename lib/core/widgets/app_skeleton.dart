import 'package:material_ui/material_ui.dart';
import 'package:tcp/app/theme/app_colors.dart';

class AppSkeleton extends StatefulWidget {
  final double? width;
  final double height;
  final double radius;
  final BoxShape shape;

  const AppSkeleton({
    super.key,
    this.width,
    this.height = 14,
    this.radius = 8,
    this.shape = BoxShape.rectangle,
  });

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: widget.shape,
            borderRadius: widget.shape == BoxShape.circle
                ? null
                : BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-1.5 + 3 * _controller.value, 0),
              end: Alignment(-0.5 + 3 * _controller.value, 0),
              colors: const [
                AppColors.lightBlue,
                AppColors.white,
                AppColors.lightBlue,
              ],
            ),
          ),
        );
      },
    );
  }
}

class AppSkeletonCard extends StatelessWidget {
  final int lines;
  final bool showAvatar;

  const AppSkeletonCard({super.key, this.lines = 3, this.showAvatar = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (showAvatar) ...[
                const AppSkeleton(
                  width: 48,
                  height: 48,
                  shape: BoxShape.circle,
                ),
                const SizedBox(width: 12),
              ],
              const Expanded(child: AppSkeleton(height: 16)),
            ],
          ),
          const SizedBox(height: 15),
          for (int i = 0; i < lines; i++) ...[
            AppSkeleton(
              width: i == lines - 1 ? 150 : double.infinity,
              height: 11,
            ),
            if (i != lines - 1) const SizedBox(height: 11),
          ],
        ],
      ),
    );
  }
}

class AppDashboardSkeleton extends StatelessWidget {
  const AppDashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSkeleton(height: 125, radius: 24),
        SizedBox(height: 16),
        AppSkeletonCard(showAvatar: true, lines: 2),
        AppSkeletonCard(lines: 3),
        AppSkeletonCard(lines: 3),
      ],
    );
  }
}
