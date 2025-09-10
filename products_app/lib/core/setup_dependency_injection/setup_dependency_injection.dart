import 'package:get_it/get_it.dart';
import 'package:products_app/core/setup_dependency_injection/setup_dependency_injection_api_client.dart';
import 'package:products_app/core/setup_dependency_injection/setup_dependency_injection_blocs.dart';
import 'package:products_app/core/setup_dependency_injection/setup_dependency_injection_datasources.dart';
import 'package:products_app/core/setup_dependency_injection/setup_dependency_injection_repositories.dart';

GetIt getIt = GetIt.instance;

void setUpDependencyInjection() {

  setUpDependencyInjectionApiClient(getIt);
  
  setUpDependencyInjectionDatasources(getIt);

  setUpDependencyInjectionRepositories(getIt);

  setUpDependencyInjectionBlocs(getIt);
}