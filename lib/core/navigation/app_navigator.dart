import 'package:flutter/material.dart';

/// Hiệu ứng chuyển trang trượt nhẹ + mờ dần từ dưới lên.
class SlideUpRoute<T> extends PageRouteBuilder<T> {
  SlideUpRoute(this.widget, {String? routeName})
      : super(
          settings: routeName != null ? RouteSettings(name: routeName) : null,
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) =>
              widget,
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) =>
              const FadeUpwardsPageTransitionsBuilder().buildTransitions(
            null,
            context,
            animation,
            secondaryAnimation,
            child,
          ),
        );

  final Widget widget;
}

/// Hiệu ứng chuyển trang trượt từ dưới màn hình lên (dùng cho popUpPage).
class SlideBottomRoute<T> extends PageRouteBuilder<T> {
  SlideBottomRoute(this.widget, this.routeName)
      : super(
          settings: RouteSettings(name: routeName),
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) =>
              widget,
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) =>
              SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.0, 1.0),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );

  final Widget widget;
  final String? routeName;
}

/// Tên các route chính trong ứng dụng.
abstract final class Routes {
  static const String home = '/home';
  static const String login = '/login';
  static const String welcome = '/welcome';
  static const String profile = '/profile';
}

/// Key điều hướng toàn cục gắn vào MaterialApp.
abstract final class AppNavigator {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}

Future<T?> navigateTo<T>(
  Widget screen,
  BuildContext context, {
  String? route,
}) {
  return Navigator.push<T>(
    context,
    MaterialPageRoute<T>(
      settings: route != null ? RouteSettings(name: route) : null,
      builder: (_) => screen,
    ),
  );
}

Future<T?> navigateWithName<T>(
  BuildContext context,
  Widget screen,
  String? name,
) {
  return Navigator.push<T>(
    context,
    MaterialPageRoute<T>(
      settings: RouteSettings(name: name),
      builder: (_) => screen,
    ),
  );
}

Future<T?> goAndRemoveAll<T>(
  Widget screen,
  BuildContext context, {
  String? routeName,
}) {
  return Navigator.pushAndRemoveUntil<T>(
    context,
    MaterialPageRoute<T>(
      settings: routeName != null ? RouteSettings(name: routeName) : null,
      builder: (_) => screen,
    ),
    (Route<dynamic> route) => false,
  );
}

void popUntil(BuildContext context, String? name) {
  Navigator.popUntil(
    context,
    ModalRoute.withName(name ?? Routes.home),
  );
}

Future<T?> popUp<T>(Widget screen, BuildContext context, {String? routeName}) {
  return Navigator.push<T>(
    context,
    SlideUpRoute<T>(screen, routeName: routeName),
  );
}

Future<T?> popUpPage<T extends Object?>(
  Widget screen,
  BuildContext context, {
  String? routeName,
  bool replace = false,
}) {
  if (replace) {
    return Navigator.pushReplacement<T, T>(
      context,
      SlideBottomRoute<T>(screen, routeName),
    );
  }
  return Navigator.push<T>(
    context,
    SlideBottomRoute<T>(screen, routeName),
  );
}

void pop<T>(BuildContext context, {T? result}) {
  if (Navigator.canPop(context)) {
    Navigator.pop<T>(context, result);
  }
}
