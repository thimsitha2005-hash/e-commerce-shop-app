import 'package:flutter/material.dart';
import '../model/category.dart';
import '../model/products.dart';
import '../services/product_service.dart';
import '../widgets/product_items.dart';
import '../widgets/search_sort_bar.dart';

class AllProductsPage extends StatefulWidget {
  /// If a value is provided → select that category upon page load
  final String? initialCategorySlug;
  const AllProductsPage({super.key, this.initialCategorySlug});

  @override
  State<AllProductsPage> createState() => _AllProductsPageState();
}

class _AllProductsPageState extends State<AllProductsPage> {
  final ProductService productService = ProductService();
  List<Product> listProduct = [];
  List<Category> listCategory = [];
  bool isLoading = true;
  String? errorMessage;

  String _query = '';
  SortOption _sort = SortOption.none;
  String? _categorySlug;

  @override
  void initState() {
    super.initState();
    _categorySlug = widget.initialCategorySlug;
    fetchData();
  }

  @override
  void didUpdateWidget(covariant AllProductsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategorySlug != oldWidget.initialCategorySlug) {
      setState(() => _categorySlug = widget.initialCategorySlug);
    }
  }

  Future<void> fetchData() async {
    try {
      final categoriesFuture = productService.getAllCategories();
      final productsFuture = productService.getAllProducts();
      final categories = await categoriesFuture;
      final products = await productsFuture;
      if (!mounted) return;
      setState(() {
        listCategory = categories;
        listProduct = products;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Unable to retrieve data; please try again.';
        isLoading = false;
      });
    }
  }

  List<Product> get _filtered {
    final q = _query.trim().toLowerCase();

    final list = listProduct.where((p) {
      final matchCategory =
          _categorySlug == null || p.category == _categorySlug;
      final matchQuery = q.isEmpty || p.title.toLowerCase().contains(q);
      return matchCategory && matchQuery;
    }).toList();

    switch (_sort) {
      case SortOption.priceLowHigh:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighLow:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.none:
        break;
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final products = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Products',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!),
            TextButton(
              onPressed: () {
                setState(() {
                  isLoading = true;
                  errorMessage = null;
                });
                fetchData();
              },
              child: const Text('Please try again!'),
            ),
          ],
        ),
      )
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
          _buildCategoryChips(),
          Expanded(
            child: products.isEmpty
                ? const Center(child: Text('Can not find product'))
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

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _chip('All', _categorySlug == null, () {
            setState(() => _categorySlug = null);
          }),
          for (final c in listCategory)
            _chip(c.name, _categorySlug == c.slug, () {
              setState(() => _categorySlug = c.slug);
            }),
        ],
      ),
    );
  }

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: Colors.red,
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.black87,
        ),
        showCheckmark: false,
        onSelected: (_) => onTap(),
      ),
    );
  }
}