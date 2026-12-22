import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Ảnh đại diện dùng chung, hỗ trợ ảnh mạng, chữ cái đầu hoặc icon mặc định.
class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = 44,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderWidth = 0,
    this.onTap,
  });

  final String? imageUrl;
  final String? name;
  final double size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double borderWidth;
  final VoidCallback? onTap;

  String get _initials {
    if (name == null || name!.trim().isEmpty) return '';
    final parts = name!.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final diameter = size.w;
    final hasImage = imageUrl != null && imageUrl!.trim().isNotEmpty;

    Widget avatar = Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? colorScheme.primaryContainer,
        border: borderWidth > 0
            ? Border.all(
                color: borderColor ?? colorScheme.primary,
                width: borderWidth,
              )
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: hasImage
          ? Image.network(
              imageUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildFallback(theme, colorScheme),
            )
          : _buildFallback(theme, colorScheme),
    );

    if (onTap != null) {
      avatar = GestureDetector(onTap: onTap, child: avatar);
    }
    return avatar;
  }

  Widget _buildFallback(ThemeData theme, ColorScheme colorScheme) {
    final fg = foregroundColor ?? colorScheme.onPrimaryContainer;
    if (_initials.isNotEmpty) {
      return Center(
        child: Text(
          _initials,
          style: theme.textTheme.titleMedium?.copyWith(
            color: fg,
            fontWeight: FontWeight.w600,
            fontSize: (size * 0.36).sp,
          ),
        ),
      );
    }
    return Icon(
      Icons.person_rounded,
      size: (size * 0.55).sp,
      color: fg,
    );
  }
}
