// lib/ui/widgets/keyword_search.widget.dart

import 'package:ecom_app/application/providers/products.providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KeywordSearchWidget extends ConsumerWidget {
  const KeywordSearchWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        decoration: const InputDecoration(
          hintText: "Product name search",
          suffixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (value) {
          ref.read(searchKeywordStateProvider.notifier).state = value;
        },
      ),
    );
  }
}