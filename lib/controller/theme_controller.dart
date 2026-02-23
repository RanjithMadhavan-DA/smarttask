import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  Rx<Color> primaryColor = Colors.white.obs;

  void changeTheme(String colorName) {
    switch (colorName) {
      case 'Blue':
        primaryColor.value = Colors.blue;
        break;
      case 'Red':
        primaryColor.value = Colors.red;
        break;
      case 'Green':
        primaryColor.value = Colors.green;
        break;
      case 'Orange':
        primaryColor.value = Colors.orange;
        break;
      case 'Pink':
        primaryColor.value = Colors.pink;
        break;
      default:
        primaryColor.value = Colors.white;
    }
  }
}
