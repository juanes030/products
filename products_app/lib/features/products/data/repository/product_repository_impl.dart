import 'package:products_app/core/network/connection_validator.dart';
import 'package:products_app/features/products/data/datasource/product_datasource.dart';
import 'package:products_app/features/products/data/models/product_model.dart';
import 'package:products_app/features/products/data/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDatasource datasource;
  final ConnectionValidator connectionValidator;

  ProductRepositoryImpl({required this.datasource, required this.connectionValidator});

  @override
  Future<List<ProductModel>> fetchProducts() async {
    await connectionValidator.isConnectedToTheInternet();
    return datasource.getProducts();
  }

  @override
  Future<Map<String, dynamic>> fetchProductById(int id) async {
    await connectionValidator.isConnectedToTheInternet();
    return datasource.getProductById(id);
  }

  @override
  Future<Map<String, dynamic>> addProduct(Map<String, dynamic> product) async {
    await connectionValidator.isConnectedToTheInternet();
    return datasource.createProduct(product);
  }

  @override
  Future<Map<String, dynamic>> modifyProduct(int id, Map<String, dynamic> product) async {
    await connectionValidator.isConnectedToTheInternet();
    return datasource.updateProduct(id, product);
  }

  @override
  Future<void> removeProduct(int id) async {
    await connectionValidator.isConnectedToTheInternet();
    return datasource.deleteProduct(id);
  }
}
