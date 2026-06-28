// lib/application/providers/products.providers.dart

import 'package:ecom_app/data/products.repository.dart';
import 'package:ecom_app/domain/product.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// 1. Fournit une instance unique du repository (Data Layer)
final productRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepository();
});

// 2. Fournit la liste complète des produits (lecture simple, non réactive au state)
final allProductsProvider = Provider<List<Product>>((ref) {
  return ref.read(productRepositoryProvider).getAllProducts();
});

// 3. État mutable représentant le mot-clé tapé par l'utilisateur dans la recherche
final searchKeywordStateProvider = StateProvider<String>((ref) {
  return "";
});

// 4. Liste filtrée selon le mot-clé courant (se recalcule à chaque changement de mot-clé)
final searchProductsProvider = Provider<List<Product>>((ref) {
  final repository = ref.read(productRepositoryProvider);
  final keyword = ref.watch(searchKeywordStateProvider);
  return repository.searchProducts(keyword);
});