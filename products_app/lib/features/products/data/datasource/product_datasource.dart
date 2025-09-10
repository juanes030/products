import 'package:products_app/features/products/data/models/product_model.dart';

abstract class ProductDatasource {
  Future<List<ProductModel>> getProducts();
  Future<Map<String, dynamic>> getProductById(int id);
  Future<Map<String, dynamic>> createProduct(Map<String, dynamic> product);
  Future<Map<String, dynamic>> updateProduct(int id, Map<String, dynamic> product);
  Future<void> deleteProduct(int id);
}