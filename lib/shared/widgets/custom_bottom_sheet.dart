import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Bảng thao tác (BottomSheet) dùng chung, tự động thích ứng theo Light/Dark theme.
class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    this.title,
    required this.child,
    this.padding,
  });

  final String? title;
  final Widget child;
  final EdgeInsetsGeometry? padding;

  /// Hiển thị CustomBottomSheet.
  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    required Widget child,
    bool isScrollControlled = true,
    bool isDismissible = true,
    EdgeInsetsGeometry? padding,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => CustomBottomSheet(
        title: title,
        padding: padding,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SafeArea(
      child: Padding(
        padding: padding ??
            EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              top: 12.h,
              bottom: 16.h + MediaQuery.viewInsetsOf(context).bottom,
            ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: colorScheme.outline,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            if (title != null && title!.isNotEmpty) ...[
              SizedBox(height: 16.h),
              Text(
                title!,
                style: theme.textTheme.titleLarge,
              ),
              SizedBox(height: 12.h),
            ] else
              SizedBox(height: 12.h),
            child,
          ],
        ),
      ),
    );
  }
}
