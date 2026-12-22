import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets.dart';
import '../../core/theme/app_colors.dart';
import '../../generated/l10n.dart';
import '../../shared/widgets/widgets.dart';
import '../widgets/dashed_curve_background_painter.dart';

/// Màn hình chào mừng với nút Đăng nhập và Tạo tài khoản.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, this.onLoginTap, this.onCreateAccountTap});

  final VoidCallback? onLoginTap;
  final VoidCallback? onCreateAccountTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: const DashedCurveBackgroundPainter(
                showTopDot: false,
                showBottomDot: false,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  SizedBox(height: 12.h),
                  // Pill Kapibara góc trên trái
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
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
                          ClipOval(
                            child: Image.asset(
                              ImageAssets.icSplash,
                              width: 20.w,
                              height: 20.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            S.of(context).appTitle,
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Ảnh trung tâm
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
                                ImageAssets.icWelcome,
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
                            Icons.waving_hand_rounded,
                            color: AppColors.splashGreen,
                            size: 20.sp,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  Text(
                    S.of(context).welcomeTitle,
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      S.of(context).welcomeDesc,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const Spacer(),

                  // Nút Đăng nhập & Tạo tài khoản
                  CustomButton(
                    text: S.of(context).login,
                    backgroundColor: AppColors.splashAccent,
                    textColor: AppColors.surface,
                    onPressed:
                        onLoginTap ??
                        () {
                          // TODO()
                        },
                  ),
                  SizedBox(height: 12.h),
                  CustomButton(
                    text: S.of(context).createAccount,
                    isOutlined: true,
                    backgroundColor: AppColors.splashSoftPink,
                    textColor: AppColors.textPrimary,
                    onPressed:
                        onCreateAccountTap ??
                        () {
                          // TODO()
                        },
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
