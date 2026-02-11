import 'package:flutter/material.dart';
import 'package:mini_mart/config/spacing/app_spacing.dart';

class ProductSearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const ProductSearchField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: TextField(
        onChanged: onChanged,
        decoration: const InputDecoration(
          hintText: 'Search products...',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
