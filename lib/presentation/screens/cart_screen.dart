import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mart/config/spacing/app_spacing.dart';
import 'package:mini_mart/presentation/widgets/cart_item_card.dart';
import 'package:mini_mart/presentation/widgets/cart_summary_section.dart';
import 'package:mini_mart/presentation/widgets/clear_cart_dialog.dart';
import 'package:mini_mart/presentation/widgets/empty_cart_view.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access cart state from provider
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pushReplacement('/products'),
        ),
        title: const Text('Shopping Cart'),
        actions: [
          if (cart.itemCount > 0)
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => ClearCartDialog(onConfirm: cart.clearCart),
                );
              },
              child: const Text('Clear Cart'),
            ),
        ],
      ),
      body: cart.itemCount == 0
          ? const EmptyCartView()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items.values.toList()[index];

                      return CartItemCard(item: item);
                    },
                  ),
                ),
                CartSummarySection(total: cart.totalAmount, onCheckout: () {}),
                SizedBox(height: AppSpacing.lg),
              ],
            ),
    );
  }
}
