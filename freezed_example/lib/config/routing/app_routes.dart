import 'package:freezed_example/core/utils/auth_notifier.dart';
import 'package:freezed_example/features/authentication/presentation/view/signup_page.dart';
import 'package:freezed_example/features/product/presentation/view/product_details.dart';
import '/core/imports/app_imports.dart';

String? _redirect(BuildContext context, GoRouterState state) {
  final isAuthenticated = getIt<AuthNotifier>().isAuthenticated;
  final isAuthRoute = ['/login', '/signup'].contains(state.matchedLocation);

  if (!isAuthenticated && !isAuthRoute) return '/login';
  if (isAuthenticated && isAuthRoute) return '/users';

  return null;
}

final GoRouter router = GoRouter(
  initialLocation: '/login',
  refreshListenable: getIt<AuthNotifier>(),
  redirect: _redirect,
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(path: '/users', builder: (context, state) => const UsersList()),
    GoRoute(
      path: '/products',
      builder: (context, state) => const ProductPage(),
    ),
    GoRoute(path: '/carts', builder: (context, state) => const CartsPage()),
    GoRoute(
      path: '/products/:id',
      builder: (context, state) => ProductDetails(),
    ),
    GoRoute(path: '/signup', builder: (context, state) => SignUpPage()),
    GoRoute(path: '/profile', builder: (context, state) => const CartsPage()),
  ],
);
