class ProductModel {
  final List<Product> products;

  ProductModel({required this.products});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(products: (json['products'] as List).map((elem)=> Product.fromJson(elem)).toList());
  }
}

class Product {
  final int id;
  final String name;
  final double rating;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.rating,
    required this.price,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      rating: (json['rating'] as num).toDouble(),
      price: (json['price'] as num).toDouble(),
    );
  }
}
