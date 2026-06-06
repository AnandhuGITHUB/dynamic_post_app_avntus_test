import 'package:go_router/go_router.dart';
import '../features/auth/pages/splash_page.dart';
import '../features/home/pages/main_page.dart';
import '../features/home/pages/create_post_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/main',
      name: 'main',
      builder: (context, state) => MainPage(),
    ),
    GoRoute(
      path: '/create-post',
      name: 'create-post',
      builder: (context, state) => CreatePostPage(),
    ),
  ],
);
