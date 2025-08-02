import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'Bmi Calculator'.toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevation: 2,
      centerTitle: true,
      backgroundColor: Color(0xFF141842),
      leading: Icon(
        Icons.menu,
        color: Colors.white,
      ),
    );
  }
}
