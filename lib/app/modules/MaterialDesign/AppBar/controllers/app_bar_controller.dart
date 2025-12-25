import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarController extends GetxController {
  // 1. State reaktif
  final RxInt selectedIndex = 0.obs;

  // 2. Data AppBar
  final List<String> appBarTypes = [
    'Basic AppBar',
    'Gradient AppBar',
    'Custom AppBar',
    'Transparent AppBar',
  ];

  // 3. Ubah AppBar
  void selectAppBar(int index) {
    selectedIndex.value = index;
    Get.log('AppBar type changed to: ${appBarTypes[index]}');
  }

  // 4. Global Snackbar
  void showSnackBar(String message) {
    Get.snackbar(
      'Aksi AppBar',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black54,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 8,
    );
  }

  // 5. Builder AppBar
  PreferredSizeWidget buildAppBar() {
    switch (selectedIndex.value) {
      case 0:
        return AppBar(
          title: const Text('Basic AppBar (GetX)'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => showSnackBar('Search pressed'),
            ),
          ],
        );

      case 1:
        return AppBar(
          title: const Text('Gradient AppBar'),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple, Colors.blue],
              ),
            ),
          ),
        );

      case 2:
        return AppBar(
          title: Row(
            children: const [
              Icon(Icons.flutter_dash),
              SizedBox(width: 8),
              Text('Custom AppBar'),
            ],
          ),
          backgroundColor: Colors.teal,
        );

      case 3:
        return AppBar(
          title: const Text('Transparent AppBar'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.black,
        );

      default:
        return AppBar(title: const Text('AppBar'));
    }
  }
}
