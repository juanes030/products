

import 'package:products_app/features/products/data/models/product_model.dart';

class ProductMapper {
  static ProductModel fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String,
      precio: (json['precio'] as num).toDouble(),
      stock: json['stock'] as int,
      enOferta: json['enOferta'] as bool,
    );
  }

  static Map<String, dynamic> toJson(ProductModel product) {
    return {
      'id': product.id,
      'nombre': product.nombre,
      'descripcion': product.descripcion,
      'precio': product.precio,
      'stock': product.stock,
      'enOferta': product.enOferta,
    };
  }
}