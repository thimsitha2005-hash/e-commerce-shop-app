import 'package:flutter/material.dart';
import '../model/products.dart';
import 'product_items.dart';

class ProductSearchDelegate extends SearchDelegate<void> {
  final List<Product> products;

  ProductSearchDelegate(this.products)
      : super(searchFieldLabel: 'search product here ...');

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);

  Widget _buildList(BuildContext context) {
    final q = query.trim().toLowerCase();
    final results = q.isEmpty
        ? products
        : products
        .where((p) =>
    p.title.toLowerCase().contains(q) ||
        p.category.toLowerCase().contains(q))
        .toList();

    if (results.isEmpty) {
      return const Center(child: Text('can not find product'));
    }

    return Padding(
      padding: const EdgeInsets.all(15),
      child: GridView.builder(
        itemCount: results.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          return ProductItem(context, results[index]);
        },
      ),
    );
  }
}