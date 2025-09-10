import 'package:get_it/get_it.dart';
import 'package:products_app/core/network/api_client.dart';
import 'package:products_app/features/products/data/datasource/product_datasource.dart';
import 'package:products_app/features/products/data/datasource/product_datasource_impl.dart';

void setUpDependencyInjectionDatasources(GetIt getIt) {
  getIt.registerLazySingleton<ProductDatasource>(() => ProductDatasourceImpl(
    apiClient: getIt<ApiClient>(),
  ));
}