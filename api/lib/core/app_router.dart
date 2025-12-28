import 'package:flutter/material.dart';

// AUTH
import '../mvc/auth/view/login_page.dart';
import '../mvc/auth/view/register_page.dart';

// POSTS (lama, masih boleh ada)
import '../mvc/posts/view/post_page.dart';

// PAGES BARU
import '../pages/main_page.dart';

class AppRouter {
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';
  static const posts = '/posts';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );

      case register:
        return MaterialPageRoute(
          builder: (_) => const RegisterPage(),
        );

      case main:
        return MaterialPageRoute(
          builder: (_) => const MainPage(),
        );

      case posts:
        return MaterialPageRoute(
          builder: (_) => const PostPage(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );
    }
  }
}
