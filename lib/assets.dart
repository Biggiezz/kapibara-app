import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ImageAssets {
  static const String icSplash = 'assets/icons/ic_splash.png';
  static const String icWelcome = 'assets/icons/ic_welcome.png';
  static const String icWelcome1 = 'assets/icons/ic_welcome_1.png';
  static const String icWelcome2 = 'assets/icons/ic_welcome_2.png';
  static const String icWelcome3 = 'assets/icons/ic_welcome_3.png';

  static const Map<String, String> serverIconMap = {};

  // static SvgPicture svgAssets(
  //     String? name, {
  //       Color? color,
  //       double? width,
  //       double? height,
  //       BlendMode blendMode = BlendMode.srcIn,
  //       String defaultImage = appbar_icon,
  //       BoxFit fit = BoxFit.contain,
  //     }) {
  //   name ??= defaultImage;
  //   return SvgPicture.asset(
  //     name,
  //     colorFilter: getColorFilter(color, blendMode),
  //     width: width,
  //     height: height,
  //     fit: fit,
  //   );
  // }

  static ColorFilter? getColorFilter(Color? color, BlendMode colorBlendMode) =>
      color == null ? null : ColorFilter.mode(color, colorBlendMode);
}

class ColorsApp {}

final formatHours = DateFormat("hh:mm a");

dynamic formatDay([String? locate]) => DateFormat("EEEE", locate);
final formatMonthYear = DateFormat("MM/yyyy");

DateFormat formatMonthYearLocate([String? locate]) =>
    DateFormat("MMMM, yyyy", locate);
const greyColor = Color(0xfff0f0f0);
final formatDate = DateFormat("dd-MM-yyyy");
final formatDate2 = DateFormat("dd/MM/yyyy");
// final formatDate3 = DateFormat("MM/dd/yyyy");
final formatDate4 = DateFormat("EEE, dd/MM/yyyy");
final formatMMMyyyy = DateFormat("MMMM/yyyy");
final dateFormat24HHmm = DateFormat("HH:mm");
final dateFormat24HHmmSS = DateFormat("HH:mm:ss");

DateFormat formatDateDay([String? locate]) =>
    DateFormat("EEEE, d MMMM yyyy", locate);
final formatDateTime = DateFormat("hh:mm a dd/MM/yyyy");
final formatDateTime2 = DateFormat("dd/MM/yyyy hh:mm a");
final formatNumber = NumberFormat('###,###.#');

class Dimension {
  static const double FIVE = 5.0;
  static const double EIGHT = 8.0;
  static const double TEN = 10.0;
  static const double APPBAR_HEIGHT = 70.0;
  static const double APPBAR_EXPANDED_HEIGHT = 150.0;
  static const double APPBAR_MAX_HEIGHT = 160.0;
  static const double ROW_IMAGE_SIZE = 45.0;
  static const double APP_ICON_SIZE = 40.0;
  static const double AVATAR_SMALL_SIZE = 64.0;
  static const double AVATAR_BIG_SIZE = 150.0;
  static const double AVATAR_MEDIUM_SIZE = 80.0;
}

class OtherAssets {
  static const String preloadedTheaters = 'assets/preloaded_data/theaters.xml';
}

/// white background with dark text
///
/// if [AppBar] possible [transparent] background (statusbar text will become Light)
///
/// then use this for set statusbar text to Dark
const systemUiOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarBrightness: Brightness.light,
  statusBarIconBrightness: Brightness.dark,
  systemStatusBarContrastEnforced: false,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
  systemNavigationBarContrastEnforced: false,
);

class StyleApp {
  static TextStyle getTitleBold(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge!.copyWith(
      fontWeight: FontWeight.bold,
      fontSize: 16.0,
    );
  }

  static TextStyle getTitle(BuildContext context) {
    return Theme.of(context).textTheme.titleLarge!.copyWith(
      fontWeight: FontWeight.normal,
      fontSize: 16.0,
    );
  }

  static TextStyle getSubTitle(BuildContext context, {Color? color}) {
    if (color != null) {
      return Theme.of(context).textTheme.titleSmall!.copyWith(
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
        color: color,
      );
    }
    return Theme.of(context).textTheme.titleSmall!.copyWith(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
    );
  }

  static TextStyle getSubTitleItalic(BuildContext context) {
    return Theme.of(context).textTheme.titleSmall!.copyWith(
      fontWeight: FontWeight.normal,
      fontSize: 14.0,
      fontStyle: FontStyle.italic,
    );
  }

  static TextStyle getButton(BuildContext context) {
    return Theme.of(context).textTheme.labelLarge!.copyWith(
      fontWeight: FontWeight.normal,
      fontSize: 17.0,
      color: Colors.white,
    );
  }

  static TextStyle getNewMemberStyle(BuildContext context, {Color? color}) {
    return Theme.of(context).textTheme.titleLarge!.copyWith(
      fontWeight: FontWeight.normal,
      fontSize: 16.0,
      color: color,
    );
  }

  static TextStyle getSubTitleBold(
    BuildContext context, {
    Color? color,
    double size = 15.0,
  }) {
    if (color != null) {
      return Theme.of(context).textTheme.titleSmall!.copyWith(
        fontWeight: FontWeight.w500,
        fontSize: size,
        color: color,
      );
    }
    return Theme.of(context).textTheme.titleSmall!.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: 14.0,
    );
  }

  static TextStyle capSmallStyle(BuildContext context, {Color? color}) {
    if (color != null) {
      return Theme.of(
        context,
      ).textTheme.bodyMedium!.copyWith(fontSize: 12.0, color: color);
    }

    return Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 20.0);
  }

  static final ButtonStyle btnOutlineRounded = ButtonStyle(
    padding: WidgetStateProperty.all(
      const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
    ),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(90)),
    ),
  );

  static const TextStyle text14_20 = TextStyle(
    fontSize: 14.0,
    height: 20.0 / 14.0,
  );

  static const TextStyle text16S400Black = TextStyle(fontSize: 16.0);

  static final TextStyle text10Medium = TextStyle(
    fontSize: 10.0.sp,
    height: 14 / 10,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text10MediumN = TextStyle(
    fontSize: 10.0.sp,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text10Regular = TextStyle(
    fontSize: 10.0.sp,
    height: 14 / 10,
  );

  static final TextStyle text12Regular = TextStyle(
    fontSize: 12.0.sp,
    height: 16 / 12,
  );

  static final TextStyle text12Medium = TextStyle(
    fontSize: 12.0.sp,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text12Bold = TextStyle(
    fontSize: 12.0.sp,
    height: 16 / 12,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle text14Regular = TextStyle(fontSize: 14.0.sp);

  static final TextStyle text14Medium = TextStyle(
    fontSize: 14.0.sp,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text14Bold = text14Regular.copyWith(
    fontWeight: FontWeight.bold,
  );

  static final TextStyle text16Regular = TextStyle(
    fontSize: 16.0.sp,
    height: 20 / 16,
  );

  static final TextStyle text16Medium = TextStyle(
    fontSize: 16.0.sp,
    height: 20 / 16,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text16H24Regular = text16Regular.copyWith(
    height: 24 / 16,
  );

  static final TextStyle text16H24Medium = text16Medium.copyWith(
    height: 24 / 16,
  );

  static final TextStyle text16H24Bold = text16Bold.copyWith(height: 24 / 16);

  static final TextStyle text16Bold = TextStyle(
    fontSize: 16.0.sp,
    height: 20 / 16,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle text16SemiBold = TextStyle(
    fontSize: 16.0.sp,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle text18Regular = TextStyle(
    fontSize: 18.0.sp,
    height: 24 / 18,
  );

  static final TextStyle text18Medium = TextStyle(
    fontSize: 18.0.sp,
    height: 24 / 18,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text20Regular = TextStyle(
    fontSize: 20.0.sp,
    height: 28 / 24,
  );

  static final TextStyle text20Medium = text20Regular.copyWith(
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text20SemiBold = text20Regular.copyWith(
    fontWeight: FontWeight.w600,
  );

  static final TextStyle text20Bold = text20Regular.copyWith(
    fontWeight: FontWeight.w700,
  );

  static final TextStyle text24Medium = TextStyle(
    fontSize: 24.0.sp,
    height: 32 / 24,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text24Bold = TextStyle(
    fontSize: 24.0.sp,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle text25Regular = TextStyle(
    fontSize: 25.0.sp,
    height: 30 / 25,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle text30Medium = TextStyle(
    fontSize: 30.0.sp,
    height: 38 / 30,
    fontWeight: FontWeight.w500,
  );

  static final TextStyle text30Bold = TextStyle(
    fontSize: 30.0.sp,
    height: 38 / 30,
    fontWeight: FontWeight.w700,
  );
}
