import 'package:flutter/material.dart';
import '../model/category.dart';
import '../model/products.dart';
import '../services/product_service.dart';
import '../widgets/product_items.dart';
import '../widgets/search_sort_bar.dart';

class CategoryProductsPage extends StatefulWidget {
  final Category category;
  const CategoryProductsPage({super.key, required this.category});

  @override
  State<CategoryProductsPage> createState() => _CategoryProductsPageState();
}

class _CategoryProductsPageState extends State<CategoryProductsPage> {
  final ProductService productService = ProductService();
  List<Product> listProduct = [];
  bool isLoading = true;

  String _query = '';
  SortOption _sort = SortOption.none;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  String? errorMessage;
  Future<void> fetchProducts() async {
    try {
      final all = await productService.getAllProducts();
      if (!mounted) return;
      setState(() {
        listProduct =
            all.where((p) => p.category == widget.category.slug).toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Can not get data. try again!';
        isLoading = false;
      });
    }
  }

  List<Product> get _filtered {
    final q = _query.trim().toLowerCase();
    final list = listProduct
        .where((p) => q.isEmpty || p.title.toLowerCase().contains(q))
        .toList();

    if (_sort == SortOption.priceLowHigh) {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sort == SortOption.priceHighLow) {
      list.sort((a, b) => b.price.compareTo(a.price));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final products = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.category.name}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 6),
            child: SearchSortBar(
              onSearchChanged: (v) => setState(() => _query = v),
              sort: _sort,
              onSortChanged: (v) => setState(() => _sort = v),
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? const Center(
                child: Text('No products in this category.'))
                : Padding(
              padding: const EdgeInsets.all(15.0),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return ProductItem(context, products[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}