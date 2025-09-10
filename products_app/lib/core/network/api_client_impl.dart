import 'package:products_app/core/network/api_client.dart';
import 'package:dio/dio.dart';

class ApiClientImpl implements ApiClient {
  final Dio _dio;

  ApiClientImpl({String baseUrl = "http://localhost:4000"})
      : _dio = Dio(BaseOptions(baseUrl: baseUrl));
      
  @override
  Future<dynamic> get(String endpoint) async {
    final response = await _dio.get(endpoint);
    return response.data;
  }

  @override
  Future<dynamic> post(String endpoint, {Map<String, dynamic>? data}) async {
    final response = await _dio.post(endpoint, data: data);
    return response.data;
  }

  @override
  Future<dynamic> put(String endpoint, {Map<String, dynamic>? data}) async {
    final response = await _dio.put(endpoint, data: data);
    return response.data;
  }

  @override
  Future<dynamic> delete(String endpoint) async {
    final response = await _dio.delete(endpoint);
    return response.data;
  }
}