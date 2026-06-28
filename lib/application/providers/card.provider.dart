// lib/application/providers/card.provider.dart

import 'package:ecom_app/domain/product.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Notifier qui gère l'état du panier (un Set évite les doublons)
class CardNotifier extends Notifier<Set<Product>> {
  @override
  Set<Product> build() {
    return {};
  }

  void addProduct(Product product) {
    state = {...state, product};
  }

  void removeProduct(Product product) {
    state = {...state}..remove(product);
  }

  // NOUVEAU : bascule l'état "selected" du produit (utilise copyWith)
  void toggleSelection(Product product) {
    final updatedProduct = product.copyWith(selected: !product.selected);
    state = {...state}
      ..remove(product)
      ..add(updatedProduct);
  }
}

// 2. Provider exposant le CardNotifier
final cardProvider = NotifierProvider<CardNotifier, Set<Product>>(() {
  return CardNotifier();
});

// 3. Montant total à payer (somme de price * quantity pour chaque produit du panier)
final totalAmountProvider = Provider<double>((ref) {
  final cardProducts = ref.watch(cardProvider);
  double total = 0;
  for (var product in cardProducts) {
    total += product.price * product.quantity;
  }
  return total;
});

// 4. Nombre d'articles différents dans le panier (pour le badge de l'AppBar)
final countOfSelectedProductsProvider = Provider<int>((ref) {
  final cardProducts = ref.watch(cardProvider);
  return cardProducts.length;
});