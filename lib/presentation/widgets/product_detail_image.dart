import 'package:flutter/material.dart';

class ProductDetailImage extends StatelessWidget {
  final String imageUrl;

  const ProductDetailImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      color: Colors.white,
      child: Image.network(imageUrl, fit: BoxFit.contain),
    );
  }
}
