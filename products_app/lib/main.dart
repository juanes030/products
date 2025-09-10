import 'package:flutter/material.dart';
import 'package:products_app/core/config/router/app_router.dart';
import 'package:products_app/core/config/theme/app_theme.dart';
import 'package:products_app/core/setup_dependency_injection/setup_dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products_app/features/products/presentation/blocs/product/product_bloc.dart';

void main() async {
  setUpDependencyInjection();
  runApp(const BlocsProviders());
}

class BlocsProviders extends StatelessWidget {
  const BlocsProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductBloc>(create: (context) => getIt<ProductBloc>()..add(GetProductsEvent())),
      ],
      child: const MainApp(),
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      theme: AppTheme().getTheme(),
      debugShowCheckedModeBanner: false
    );
  }
}
