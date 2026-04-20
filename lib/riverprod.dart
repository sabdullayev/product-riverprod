import 'package:flutter_riverpod/legacy.dart';
// import 'package:tests/counter/providers/counter_provider.dart';
import 'package:tests/product/providers/product_provider.dart';
// import 'package:tests/to-do_app/providers/to_do_provider.dart';

// final counterProvider = ChangeNotifierProvider<CounterProvider>(
//   (ref) => CounterProvider(),
// );
// final toDoProvider = ChangeNotifierProvider<ToDoProvider>(
//   (ref) => ToDoProvider(),
// );
final productProvider = ChangeNotifierProvider<ProductProvider>(
  (ref) => ProductProvider(),
);
