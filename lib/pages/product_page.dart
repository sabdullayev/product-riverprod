import 'package:flutter/material.dart';
import 'package:tests/models/products.dart';
import 'package:tests/services/http_service.dart';

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  List<Product> products = []; 
  bool isLoading = false;

  Future<void> removeProduct(int id, int index) async {
    try {
      await deleteProduct(id);
      setState(() {
        products.removeAt(index); 
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Удалено (имитация)')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Ошибка: $e')));
    }
  }

  Future<void> addNewProduct() async {
    try {
      final newProd = await createProduct('Новый крутой товар');
      setState(() {
        products.insert(0, newProd); 
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Ошибка: $e')));
    }
  }

  Future<void> loadAllProducts() async {
    setState(() => isLoading = true);

    try {
      final result = await fetchAllProducts();
      setState(() {
        products = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Ошибка: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Все продукты')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: isLoading ? null : loadAllProducts,
              child: Text(
                products.isEmpty ? 'Загрузить все продукты' : 'Обновить список',
              ),
            ),
          ),

          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator()) 
                : products.isEmpty
                ? const Center(
                    child: Text('Нажми кнопку, чтобы увидеть товары'),
                  )
                : ListView.builder(
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final item = products[index];
                      return Card(
                        child: ListTile(
                          leading: Image.network(item.thumbnail, width: 50),
                          title: Text(item.title),
                          subtitle: Text('${item.price} \$'),
                          // Кнопка удаления
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => removeProduct(item.id, index),
                          ),
                          // Кнопка обновления при долгом нажатии
                          onLongPress: () async {
                            try {
                              final updated = await updateProduct(
                                item.id,
                                "Измененное имя",
                              );
                              setState(() {
                                products[index] = updated;
                              });
                            } catch (e) {
                              print(e);
                            }
                          },
                        ),
                      );
                    },
                  )
          ),
        ],
      ),
    );
  }
}
