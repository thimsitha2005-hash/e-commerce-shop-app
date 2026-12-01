import 'package:ecommerce_app/config/app_config.dart';
import 'package:ecommerce_app/model/category.dart' show Category, categoryFromJson;
import 'package:ecommerce_app/model/products.dart';
import 'package:http/http.dart' as http;

class ProductService {
  Future<List<Product>> getAllProducts() async {
    final url = Uri.https(AppConfig.baseUrl, AppConfig.product, {'limit': '0'});
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return productsFromJson(response.body).products;
    }
    throw Exception('Failed to load products (${response.statusCode})');
  }

  Future<List<Category>> getAllCategories() async {
    final url = Uri.https(AppConfig.baseUrl, AppConfig.category);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return categoryFromJson(response.body);
    }
    throw Exception('Failed to load categories (${response.statusCode})');
  }
}