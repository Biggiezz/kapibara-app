import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../assets.dart';
import '../../core/navigation/app_navigator.dart';
import '../../core/theme/app_colors.dart';
import '../../generated/l10n.dart';
import '../../shared/widgets/widgets.dart';
import '../welcome/welcome_screen.dart';
import '../widgets/dashed_curve_background_painter.dart';

/// Màn hình giới thiệu (Onboarding) gồm 3 bước trước khi vào màn hình Đăng nhập.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToWelcome() {
    goAndRemoveAll(
      const WelcomeScreen(),
      context,
      routeName: Routes.welcome,
    );
  }

  void _onNext() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToWelcome();
    }
  }

  void _onBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final items = [
      _OnboardingItem(
        imagePath: ImageAssets.icWelcome1,
        title: S.of(context).onboardingTitle1,
        description: S.of(context).onboardingDesc1,
        topIcon: Icons.people_outline_rounded,
        topIconColor: AppColors.splashCoral,
        bottomIcon: Icons.favorite_rounded,
        bottomIconColor: AppColors.splashGreen,
      ),
      _OnboardingItem(
        imagePath: ImageAssets.icWelcome2,
        title: S.of(context).onboardingTitle2,
        description: S.of(context).onboardingDesc2,
        topIcon: Icons.location_on_rounded,
        topIconColor: AppColors.splashGreen,
        bottomIcon: Icons.near_me_rounded,
        bottomIconColor: AppColors.splashCoral,
      ),
      _OnboardingItem(
        imagePath: ImageAssets.icWelcome3,
        title: S.of(context).onboardingTitle3,
        description: S.of(context).onboardingDesc3,
        topIcon: Icons.camera_alt_outlined,
        topIconColor: AppColors.splashCoral,
        bottomIcon: Icons.add_location_alt_rounded,
        bottomIconColor: AppColors.splashGreen,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: const DashedCurveBackgroundPainter(
                showBottomCurve: false,
                showBottomDot: false,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Header: Pill Kapibara + Bỏ qua
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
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
                      TextButton(
                        onPressed: _goToWelcome,
                        child: Text(
                          S.of(context).skip,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // PageView nội dung
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: items.length,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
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
                                          item.imagePath,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 12.h,
                                    right: 16.w,
                                    child: Icon(
                                      item.topIcon,
                                      color: item.topIconColor,
                                      size: 22.sp,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 24.h,
                                    left: 16.w,
                                    child: Icon(
                                      item.bottomIcon,
                                      color: item.bottomIconColor,
                                      size: 20.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 28.h),
                            Text(
                              item.title,
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              item.description,
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                // Indicator 3 chấm
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    items.length,
                    (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        width: isActive ? 20.w : 6.w,
                        height: 6.h,
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.splashAccent
                              : AppColors.splashDotPeach,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20.h),

                // Nút Back (trang 2, 3) + Tiếp tục
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
                  child: Row(
                    children: [
                      if (_currentPage > 0) ...[
                        InkWell(
                          onTap: _onBack,
                          borderRadius: BorderRadius.circular(24.r),
                          child: Container(
                            width: 48.h,
                            height: 48.h,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.splashSoftPink,
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              Icons.arrow_back_rounded,
                              color: AppColors.textPrimary,
                              size: 20.sp,
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                      ],
                      Expanded(
                        child: CustomButton(
                          text: S.of(context).next,
                          backgroundColor: AppColors.splashAccent,
                          textColor: AppColors.surface,
                          onPressed: _onNext,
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

class _OnboardingItem {
  const _OnboardingItem({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.topIcon,
    required this.topIconColor,
    required this.bottomIcon,
    required this.bottomIconColor,
  });

  final String imagePath;
  final String title;
  final String description;
  final IconData topIcon;
  final Color topIconColor;
  final IconData bottomIcon;
  final Color bottomIconColor;
}
