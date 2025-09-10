
import 'package:products_app/core/network/api_client.dart';
import 'package:products_app/features/products/data/datasource/product_datasource.dart';
import 'package:products_app/features/products/data/mappers/product_mapper.dart';
import 'package:products_app/features/products/data/models/product_model.dart';

class ProductDatasourceImpl implements ProductDatasource {
  final ApiClient apiClient;

  ProductDatasourceImpl({required this.apiClient});

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await apiClient.get("/product");
    final List<dynamic> data = response;
    return data.map((json) => ProductMapper.fromJson(json)).toList();
  }

  @override
  Future<Map<String, dynamic>> getProductById(int id) async {
    final response = await apiClient.get("/product/$id");
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<Map<String, dynamic>> createProduct(Map<String, dynamic> product) async {
    final response = await apiClient.post("/product", data: product);
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<Map<String, dynamic>> updateProduct(int id, Map<String, dynamic> product) async {
    final response = await apiClient.put("/product/$id", data: product);
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await apiClient.delete("/product/$id");
  }
}