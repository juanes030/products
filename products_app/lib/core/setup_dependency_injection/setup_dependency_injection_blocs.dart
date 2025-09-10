import 'package:get_it/get_it.dart';
import 'package:products_app/features/products/presentation/blocs/product/product_bloc.dart';
import 'package:products_app/features/products/data/repository/product_repository.dart';

void setUpDependencyInjectionBlocs(GetIt getIt) {
  getIt.registerSingleton<ProductBloc>(ProductBloc(
    repository: getIt<ProductRepository>()
  ));
}