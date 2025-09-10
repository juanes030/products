
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:products_app/core/exceptions/exception_controlled.dart';
import 'package:products_app/core/network/connection_validator.dart';

class ConnectionValidatorImpl extends ConnectionValidator {
  final Connectivity _connectivity = Connectivity();

  @override
  Future<void> isConnectedToTheInternet() async {
    final response = await _connectivity.checkConnectivity();
    if (response.first == ConnectivityResult.none){
      throw ExceptionControlled(message:'Existen problemas de conectividad. Por favor inténtelo de nuevo.' );
    } 
  }
}