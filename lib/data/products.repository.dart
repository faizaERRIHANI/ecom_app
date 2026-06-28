// lib/data/products.repository.dart

import 'package:ecom_app/domain/product.model.dart';

class ProductsRepository {
  // Liste codée en dur (source de données statique pour ce cas pratique)
  final List<Product> products = [
    Product(
      id: 1,
      name: "Computer",
      price: 3200.0,
      quantity: 2,
      photo: "images/computer.webp",
      selected: false,
    ),
    Product(
      id: 2,
      name: "Printer",
      price: 800.0,
      quantity: 5,
      photo: "images/printer.webp",
      selected: false,
    ),
    Product(
      id: 3,
      name: "Smart Phone",
      price: 1100.0,
      quantity: 9,
      photo: "images/smartphone.webp",
      selected: false,
    ),
    Product(
      id: 4,
      name: "Tablet",
      price: 1500.0,
      quantity: 4,
      photo: "images/tablet.webp",
      selected: false,
    ),
    Product(
      id: 5,
      name: "Smart Watch",
      price: 450.0,
      quantity: 12,
      photo: "",
      selected: false,
    ),
  ];

  /// Retourne la liste complète des produits.
  List<Product> getAllProducts() {
    return products;
  }

  /// Retourne les produits dont le nom contient le mot-clé (insensible à la casse).
  /// Si le mot-clé est vide, retourne tous les produits.
  List<Product> searchProducts(String keyword) {
    if (keyword.isEmpty) {
      return products;
    }
    return products
        .where((product) =>
            product.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }
}