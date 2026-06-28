// lib/ui/pages/products.page.dart

import 'package:ecom_app/ui/widgets/header.widget.dart';
import 'package:ecom_app/ui/widgets/keyword_search.widget.dart';
import 'package:ecom_app/ui/widgets/products_list.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: const [HeaderWidget()],
      ),
      body: const Column(
        children: [
          KeywordSearchWidget(),
          Expanded(child: ProductsListWidget()),
        ],
      ),
    );
  }
}