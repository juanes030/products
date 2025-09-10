import 'package:get_it/get_it.dart';
import 'package:products_app/core/network/connection_validator.dart';
import 'package:products_app/features/products/data/datasource/product_datasource.dart';
import 'package:products_app/features/products/data/repository/product_repository.dart';
import 'package:products_app/features/products/data/repository/product_repository_impl.dart';

void setUpDependencyInjectionRepositories(GetIt getIt) {
  getIt.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(
    datasource: getIt<ProductDatasource>(),
    connectionValidator: getIt<ConnectionValidator>()));
}