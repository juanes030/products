import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int stock;
  final bool enOferta;
  final bool isFavorite;

  const ProductModel({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.stock,
    required this.enOferta,
    this.isFavorite = false,
  });

  ProductModel copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
    int? stock,
    bool? enOferta,
    bool? isFavorite,
  }) {
    return ProductModel(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      stock: stock ?? this.stock,
      enOferta: enOferta ?? this.enOferta,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props =>
      [id, nombre, descripcion, precio, stock, enOferta, isFavorite];
}
