import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tests/models/products.dart';

Future<List<Product>> fetchAllProducts() async {
  final url = Uri.parse('https://dummyjson.com/products');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic> list = data['products']; 
    return list.map((json) => Product.fromJson(json)).toList();
  } else {
    throw Exception('Ошибка загрузки списка товаров');
  }
}

Future<Product> createProduct(String title) async {
  final url = Uri.parse('https://dummyjson.com/products/add');
  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'title': title}),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return Product.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Не удалось создать продукт');
  }
}

Future<Product> updateProduct(int id, String newTitle) async {
  final url = Uri.parse('https://dummyjson.com/products/$id');
  final response = await http.put(
    url,
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'title': newTitle}),
  );

  if (response.statusCode == 200) {
    return Product.fromJson(jsonDecode(response.body));
  } else {
    throw Exception('Не удалось обновить продукт');
  }
}

Future<void> deleteProduct(int id) async {
  final url = Uri.parse('https://dummyjson.com/products/$id');
  final response = await http.delete(url);

  if (response.statusCode != 200) {
    throw Exception('Не удалось удалить продукт');
  }
}
