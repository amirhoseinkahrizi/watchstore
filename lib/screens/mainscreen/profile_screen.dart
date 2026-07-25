import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/mainscreen/product_single_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amberAccent,
      child: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => ProductSingleScreen())),
          child: Text("رفتن به صفحه پروفایل ", style: TextStyle(fontSize: 35)),
        ),
      ),
    );
  }
}
