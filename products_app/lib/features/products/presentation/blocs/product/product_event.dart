part of 'product_bloc.dart';

sealed class ProductEvent {
  const ProductEvent();
}

class GetProductsEvent extends ProductEvent {}

class AddProduct extends ProductEvent {
  final ProductModel product;
  AddProduct(this.product);
}

class UpdateProduct extends ProductEvent {
  final ProductModel product;
  UpdateProduct(this.product);
}

class DeleteProduct extends ProductEvent {
  final int id;
  DeleteProduct(this.id);
}

class ToggleFavoriteEvent extends ProductEvent {
  final int productId;
  const ToggleFavoriteEvent(this.productId);
}

class GetBatteryLevelEvent extends ProductEvent {}