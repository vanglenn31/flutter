
import 'package:flutter/material.dart';
import 'package:my_first_app/sitesync/resources/constant/app_colors.dart';


class InventoryView extends StatelessWidget {
  const InventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Inventory'),
      ),
      body: const Center(
        child: Text(
          'Construction Materials',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
