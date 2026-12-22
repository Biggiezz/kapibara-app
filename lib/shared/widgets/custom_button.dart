import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Nút bấm dùng chung cho toàn bộ dự án, tự động thích ứng theo Light/Dark theme.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.icon,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final borderRadius = BorderRadius.circular(8.r);

    final effectiveBgColor = backgroundColor ?? colorScheme.primary;
    final effectiveFgColor = textColor ??
        (isOutlined ? colorScheme.primary : colorScheme.onPrimary);

    final child = isLoading
        ? SizedBox(
            width: 20.w,
            height: 20.w,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(effectiveFgColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!,
                SizedBox(width: 8.w),
              ],
              Text(
                text,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: effectiveFgColor,
                ),
              ),
            ],
          );

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: effectiveFgColor,
                side: BorderSide(color: backgroundColor ?? colorScheme.primary),
                shape: RoundedRectangleBorder(borderRadius: borderRadius),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
              child: child,
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: effectiveBgColor,
                foregroundColor: effectiveFgColor,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: borderRadius),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
              ),
              child: child,
            ),
    );
  }
}
