// lib/ui/pages/card.product.page.dart

import 'package:ecom_app/application/providers/card.provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardPage extends ConsumerWidget {
  const CardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardProducts = ref.watch(cardProvider).toList();
    final total = ref.watch(totalAmountProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Card Page")),
      body: Column(
        children: [
          // 1. En-tête avec le total
          Container(
            width: double.infinity,
            color: Colors.teal.shade50,
            padding: const EdgeInsets.all(16),
            child: Text(
              "Total : $total MAD",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // 2. Liste des produits du panier
          Expanded(
            child: cardProducts.isEmpty
                ? const Center(child: Text("Votre panier est vide"))
                : ListView.separated(
                    itemCount: cardProducts.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final product = cardProducts[index];
                      return ListTile(
                        leading: Checkbox(
                          value: product.selected,
                          onChanged: (_) {
                            ref.read(cardProvider.notifier).toggleSelection(product);
                          },
                        ),
                        title: Text(product.name),
                        subtitle: Text(
                          "${product.price} MAD  •  ${product.quantity} Units",
                        ),
                        trailing: TextButton(
                          onPressed: () {
                            ref.read(cardProvider.notifier).removeProduct(product);
                          },
                          child: const Text(
                            "Remove",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}