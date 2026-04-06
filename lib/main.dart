import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tests/models/user.dart';
import 'package:tests/test_hive_ui.dart';

void main() async {
  await Hive.initFlutter();
  
  // Регистрируем адаптер ПЕРЕД тем как открывать бокс
  Hive.registerAdapter(UserAdapter()); 
  
  await Hive.openBox<User>('userBox');
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: const TestHiveUi()),
  );
}
