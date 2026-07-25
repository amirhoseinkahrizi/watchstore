import 'package:flutter/material.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("صفحه لیست محصولات", style: TextStyle(fontSize: 35)),
      ),
    );
  }
}
