import 'dart:convert';

List<Category> categoryFromJson(String str) => List<Category>.from(
  (json.decode(str) as List).map((x) => Category.fromJson(x)),
);

class Category {
  final String slug;
  final String name;
  final String url;

  Category({
    required this.slug,
    required this.name,
    required this.url,
  });

  factory Category.fromJson(dynamic json) {
    // Older API versions return plain strings like "beauty"
    if (json is String) {
      return Category(slug: json, name: json, url: '');
    }
    return Category(
      slug: json['slug'],
      name: json['name'],
      url: json['url'],
    );
  }
}