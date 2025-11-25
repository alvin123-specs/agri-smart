import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle headlineTextFieldStyle() {
    return const TextStyle(
      color: Colors.black,
      fontSize: 25.0,
      fontWeight: FontWeight.bold,
    );

  }
  static TextStyle SimpleTextFieldStyle() {
    return const TextStyle(
      color: Colors.black,
      fontSize: 18.0,
    );

  }
  static TextStyle whiteTextFieldStyle() {
    return const TextStyle(
      color: Colors.white,
      fontSize: 18.0, fontWeight: FontWeight.bold,
    );

  }
  static TextStyle boldTextFeildStle() {
    return TextStyle(
        color: Colors.black, fontSize: 20.0, fontWeight: FontWeight.bold);
  }
  static TextStyle priceTextFeildStle() {
    return TextStyle(
        color: const Color.fromARGB(170, 0, 0, 0), fontSize: 16.0, fontWeight: FontWeight.bold);
  }
  static TextStyle boldwhiteTextFieldStyle() {
    return const TextStyle(
      color: Colors.white,
      fontSize: 28.0, fontWeight: FontWeight.bold,
    );

  }
}
