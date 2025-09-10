import 'package:go_router/go_router.dart';
import 'package:products_app/features/products/presentation/pages/offers_page.dart';
import 'package:products_app/features/products/presentation/pages/product_list_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => ProductListPage(),
    ),
    GoRoute(
      path: '/offersPage',
      builder: (context, state) => OffersPage(),
    ),
  ]
);