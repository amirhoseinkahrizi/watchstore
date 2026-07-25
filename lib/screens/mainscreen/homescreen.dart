import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/mainscreen/product_list_screen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => ProductListScreen())),
        child: Text("رفتن به صفحه لیست محصولات"),
      ),
    );
  }
}
