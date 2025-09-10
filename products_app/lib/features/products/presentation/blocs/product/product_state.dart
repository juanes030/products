part of 'product_bloc.dart';

class ProductState extends Equatable {
  final List<ProductModel> products;
  final bool isLoading;
  final String? errorMessage;
  final String? batteryLevel;

  const ProductState({
    this.products = const [],
    this.isLoading = false,
    this.errorMessage,
    this.batteryLevel,
  });

  ProductState copyWith({
    List<ProductModel>? products,
    bool? isLoading,
    String? errorMessage,
    String? batteryLevel,
  }) {
    return ProductState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      batteryLevel: batteryLevel ?? this.batteryLevel, 
    );
  }
  
  @override
  List<Object?> get props => [
    products,
    isLoading,
    errorMessage,
    batteryLevel,
  ];
}

final class ProductInitial extends ProductState {}
