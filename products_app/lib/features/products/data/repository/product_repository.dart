import 'package:products_app/features/products/data/models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> fetchProducts();
  Future<Map<String, dynamic>> fetchProductById(int id);
  Future<Map<String, dynamic>> addProduct(Map<String, dynamic> product);
  Future<Map<String, dynamic>> modifyProduct(int id, Map<String, dynamic> product);
  Future<void> removeProduct(int id);
}