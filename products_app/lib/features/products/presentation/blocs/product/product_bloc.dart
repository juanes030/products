import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:products_app/features/products/data/models/product_model.dart';
import 'package:products_app/features/products/data/repository/product_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;
  static const platform = MethodChannel('com.example.products_app/battery');
  
  ProductBloc({required this.repository}) : super(ProductInitial()) {
    on<GetProductsEvent>(_onGetProducts);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<GetBatteryLevelEvent>(_onGetBatteryLevel); 
  }

  Future<void> _onGetProducts(GetProductsEvent event,Emitter<ProductState> emit) async {
    emit(state.copyWith(isLoading: true));
    try {
      final products = await repository.fetchProducts();
      emit(state.copyWith(products: products, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false)); 
    }
  }

  Future<void> _onToggleFavorite(ToggleFavoriteEvent event, Emitter<ProductState> emit) async {
    final prefs = await SharedPreferences.getInstance();

    // obtenemos los favoritos actuales
    final current = prefs.getStringList('favorite_products') ?? [];

    // si ya existe, lo quitamos; si no, lo agregamos
    if (current.contains(event.productId.toString())) {
      current.remove(event.productId.toString());
    } else {
      current.add(event.productId.toString());
    }

    // guardamos la nueva lista
    await prefs.setStringList('favorite_products', current);

    // creamos un set para más fácil comparación
    final favIds = current.map(int.parse).toSet();

    // actualizamos la lista del state marcando favoritos
    final updatedProducts = state.products.map((p) {
      return p.copyWith(isFavorite: favIds.contains(p.id));
    }).toList();

    // emitimos el nuevo estado
    emit(state.copyWith(products: updatedProducts));
  }

  Future<void> _onGetBatteryLevel(GetBatteryLevelEvent event, Emitter<ProductState> emit) async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      emit(state.copyWith(batteryLevel: '$result %'));
    } on PlatformException catch (e) {
      emit(state.copyWith(batteryLevel: "Error: ${e.message}"));
    }
  }

}
