import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets.dart';
import '../../core/navigation/app_navigator.dart';
import '../../core/theme/app_colors.dart';
import '../../generated/l10n.dart';
import '../onboarding/onboarding_screen.dart';
import '../widgets/dashed_curve_background_painter.dart';

/// Màn hình chờ (Splash) của ứng dụng Kapibara.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        if (widget.onCompleted != null) {
          widget.onCompleted!.call();
        } else {
          goAndRemoveAll(const OnboardingScreen(), context);
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: const DashedCurveBackgroundPainter()),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 36.w,
                          height: 36.w,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.splashSoftPink,
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            Icons.location_on_rounded,
                            color: AppColors.splashAccent,
                            size: 18.sp,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: AppColors.splashSoftPink,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              color: AppColors.splashCoral,
                              size: 14.sp,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              S.of(context).socialMap,
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 240.w,
                  height: 240.w,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 210.w,
                        height: 210.w,
                        padding: EdgeInsets.all(10.w),
                        decoration: const BoxDecoration(
                          color: AppColors.splashSoftPink,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          padding: EdgeInsets.all(4.w),
                          decoration: const BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              ImageAssets.icSplash,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12.h,
                        right: 16.w,
                        child: Icon(
                          Icons.auto_awesome,
                          color: AppColors.splashCoral,
                          size: 24.sp,
                        ),
                      ),
                      Positioned(
                        bottom: 24.h,
                        left: 16.w,
                        child: Icon(
                          Icons.location_on_rounded,
                          color: AppColors.splashGreen,
                          size: 22.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18.h),
                Text(
                  S.of(context).appTitle,
                  style: textTheme.displayLarge?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  S.of(context).splashSubtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 36.h),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 140.w,
                        height: 4.h,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4.r),
                          child: AnimatedBuilder(
                            animation: _controller,
                            builder: (context, _) {
                              return LinearProgressIndicator(
                                value: _controller.value,
                                backgroundColor: AppColors.splashSoftPink,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.splashAccent,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        S.of(context).splashConnecting,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
