import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:products_app/features/products/data/models/product_model.dart';
import 'package:products_app/features/products/presentation/blocs/product/product_bloc.dart';
import 'package:products_app/shared/utils/currency_formatter.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.local_offer),
            onPressed: () {
              context.push('/offersPage');
            },
          ),
          BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    state.batteryLevel != null 
                        ? '${state.batteryLevel}%' 
                        : '--%',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.battery_full),
            onPressed: () {
              context.read<ProductBloc>().add(GetBatteryLevelEvent());
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          // Validamos loading
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Validamos error
          if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
            return Center(child: Text('Error: ${state.errorMessage}'));
          }

          // Validamos lista vacía
          if (state.products.isEmpty) {
            return const Center(child: Text('No hay productos disponibles'));
          }
          return ListView.separated(
            itemCount: state.products.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final product = state.products[index];
              return _ProductTile(product: product);
            },
          );
        }
      )
    );
  }
}

class _ProductTile extends StatelessWidget {
  final ProductModel product;
  const _ProductTile({required this.product});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.brown.shade100,
        child: Icon(Icons.local_cafe, color: Colors.brown),
      ),
      title: Text(product.nombre),
      subtitle: Text(product.descripcion, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                CurrencyFormatter.format(product.precio),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Stock: ${product.stock}'),
            ],
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border),
            color: Colors.red,
            onPressed: () {
              context.read<ProductBloc>().add(ToggleFavoriteEvent(product.id));
            },
          ),
        ],
      ),
      onTap: () {
        // Aquí podrías navegar a detalle o disparar un evento
      },
    );
  }
}