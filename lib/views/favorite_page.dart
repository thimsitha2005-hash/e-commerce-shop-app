import 'package:flutter/material.dart';
import '../model/products.dart';
import '../services/favorite_service.dart';
import '../services/product_service.dart';
import '../widgets/product_items.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  final ProductService productService = ProductService();
  List<Product> listProduct = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    listProduct = await productService.getAllProducts();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite',
          style: TextStyle(
              fontWeight: .bold,
              color: Colors.red),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListenableBuilder(
        listenable: FavoriteService.instance,
        builder: (context, _) {
          final favorites = listProduct
              .where((p) => FavoriteService.instance.isFavorite(p.id))
              .toList();

          if (favorites.isEmpty) {
            return const Center(child: Text(
                'favorite is empty',
              style: TextStyle(color: Colors.red),
            ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(15.0),
            child: GridView.builder(
              itemCount: favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                return ProductItem(context, favorites[index]);
              },
            ),
          );
        },
      ),
    );
  }
}