// lib/ui/widgets/products_list.widget.dart

import 'package:ecom_app/application/providers/card.provider.dart';
import 'package:ecom_app/application/providers/products.providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductsListWidget extends ConsumerWidget {
  const ProductsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(searchProductsProvider);

    return Container(
      color: const Color(0xFFFCEEF3), // fond rose/lavande clair
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final product = products[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(12),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Moitié gauche : image centrée dans son espace
                  Expanded(
                    flex: 1,
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: product.photo.isNotEmpty
                            ? Image.asset(
                                product.photo,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                width: 90,
                                height: 90,
                                color: Colors.grey.shade200,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  size: 36,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                  ),

                  // Trait vertical exactement au milieu
                  const VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: Color(0xFFE0E0E0),
                  ),

                  // Moitié droite : bloc texte
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${product.id}",
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product.name,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${product.price} MAD",
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontSize: 14),
                          ),
                          Text(
                            "${product.quantity} Units",
                            textAlign: TextAlign.right,
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                          ),
                          const SizedBox(height: 6),
                          GestureDetector(
                            onTap: () {
                              ref.read(cardProvider.notifier).addProduct(product);
                            },
                            child: const Text(
                              "Add To Card",
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}