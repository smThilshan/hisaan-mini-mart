import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mart/config/spacing/app_spacing.dart';
import 'package:mini_mart/core/router/app_router.dart';
import 'package:mini_mart/presentation/providers/product_provider.dart';
import 'package:mini_mart/presentation/widgets/cart_badge.dart';
import 'package:mini_mart/presentation/widgets/error_widget.dart';
import 'package:mini_mart/presentation/widgets/loading_widget.dart';
import 'package:mini_mart/presentation/widgets/product_card.dart';
import 'package:mini_mart/presentation/widgets/product_search_field.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ProductsProvider>().fetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const CartBadge(),
            onPressed: () => context.go(AppRouter.cart),
          ),
        ],
      ),
      body: Column(
        children: [
          ProductSearchField(onChanged: provider.searchProducts),
          Expanded(
            child: Builder(
              builder: (_) {
                if (provider.isLoading) {
                  return const LoadingWidget();
                }

                if (provider.error.isNotEmpty) {
                  return ErrorView(
                    message: provider.error,
                    onRetry: provider.fetchProducts,
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: AppSpacing.sm,
                    mainAxisSpacing: AppSpacing.sm,
                  ),
                  itemCount: provider.products.length,
                  itemBuilder: (context, index) {
                    final product = provider.products[index];

                    return ProductCard(
                      product: product,
                      onTap: () =>
                          context.push(AppRouter.productDetail, extra: product),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
