import '../../domain/entities/product.dart';

class ProductModel {
  final int id;
  final String title;
  final String image;
  final double price;
  final String description;

  ProductModel({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
    );
  }

  // Convert ProductModel to Product entity
  Product toEntity() {
    return Product(
      id: id,
      title: title,
      image: image,
      price: price,
      description: description,
    );
  }
}
