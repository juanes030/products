import 'package:get_it/get_it.dart';
import 'package:products_app/core/network/api_client.dart';
import 'package:products_app/core/network/api_client_impl.dart';
import 'package:products_app/core/network/connection_validator.dart';
import 'package:products_app/core/network/connection_validator_impl.dart';

void setUpDependencyInjectionApiClient(GetIt getIt) {

  getIt.registerLazySingleton<ApiClient>(() => ApiClientImpl());
  getIt.registerLazySingleton<ConnectionValidator>(() => ConnectionValidatorImpl());
}