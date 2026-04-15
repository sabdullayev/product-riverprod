import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tests/pages/product_page.dart';

void main() {

  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: const AllProductsScreen()),
  );
}
