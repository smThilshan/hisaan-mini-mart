import 'package:go_router/go_router.dart';
import 'package:mini_mart/presentation/screens/product_detail_screen.dart';
import '../../domain/entities/product.dart';
import '../../presentation/screens/splash_screen.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/product_list_screen.dart';
import '../../presentation/screens/cart_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: login, builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: products,
        builder: (context, state) => const ProductListScreen(),
      ),
      GoRoute(
        path: productDetail,
        builder: (context, state) {
          final product = state.extra as Product;
          return ProductDetailScreen(product: product);
        },
      ),
      GoRoute(path: cart, builder: (context, state) => const CartScreen()),
    ],
  );
}
