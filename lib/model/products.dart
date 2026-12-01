import 'dart:convert';

Products productsFromJson(String str) => Products.fromJson(json.decode(str));

class Products {
  List<Product> products;
  int total;
  int skip;
  int limit;

  Products({
    required this.products,
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory Products.fromJson(Map<String, dynamic> json) => Products(
    products: List<Product>.from(
      (json['products'] as List).map((x) => Product.fromJson(x)),
    ),
    total: json['total'],
    skip: json['skip'],
    limit: json['limit'],
  );
}

class Product {
  int id;
  String title;
  String description;
  String category;
  double price;
  double discountPercentage;
  double rating;
  int stock;
  List<String> tags;
  String? brand;
  String sku;
  double weight;
  Dimensions dimensions;
  String warrantyInformation;
  String shippingInformation;
  AvailabilityStatus availabilityStatus;
  List<Review> reviews;
  ReturnPolicy returnPolicy;
  int minimumOrderQuantity;
  Meta meta;
  List<String> images;
  String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    this.brand,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required this.images,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    category: json['category'],
    price: (json['price'] as num).toDouble(),
    discountPercentage: (json['discountPercentage'] as num).toDouble(),
    rating: (json['rating'] as num).toDouble(),
    stock: json['stock'],
    tags: List<String>.from(json['tags'] ?? []),
    brand: json['brand'], // nullable, missing key is fine
    sku: json['sku'],
    weight: (json['weight'] as num).toDouble(),
    dimensions: Dimensions.fromJson(json['dimensions']),
    warrantyInformation: json['warrantyInformation'],
    shippingInformation: json['shippingInformation'],
    availabilityStatus:
    availabilityValues[json['availabilityStatus']] ?? AvailabilityStatus.IN_STOCK,
    reviews: List<Review>.from(
      (json['reviews'] as List).map((x) => Review.fromJson(x)),
    ),
    returnPolicy:
    returnPolicyValues[json['returnPolicy']] ?? ReturnPolicy.NO_RETURN_POLICY,
    minimumOrderQuantity: json['minimumOrderQuantity'],
    meta: Meta.fromJson(json['meta']),
    images: List<String>.from(json['images'] ?? []),
    thumbnail: json['thumbnail'],
  );
}

enum AvailabilityStatus { IN_STOCK, LOW_STOCK }

final availabilityValues = {
  'In Stock': AvailabilityStatus.IN_STOCK,
  'Low Stock': AvailabilityStatus.LOW_STOCK,
};

enum ReturnPolicy {
  NO_RETURN_POLICY,
  THE_30_DAYS_RETURN_POLICY,
  THE_60_DAYS_RETURN_POLICY,
  THE_7_DAYS_RETURN_POLICY,
  THE_90_DAYS_RETURN_POLICY
}

final returnPolicyValues = {
  'No return policy': ReturnPolicy.NO_RETURN_POLICY,
  '30 days return policy': ReturnPolicy.THE_30_DAYS_RETURN_POLICY,
  '60 days return policy': ReturnPolicy.THE_60_DAYS_RETURN_POLICY,
  '7 days return policy': ReturnPolicy.THE_7_DAYS_RETURN_POLICY,
  '90 days return policy': ReturnPolicy.THE_90_DAYS_RETURN_POLICY,
};

class Dimensions {
  double width;
  double height;
  double depth;

  Dimensions({
    required this.width,
    required this.height,
    required this.depth,
  });

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
    width: (json['width'] as num).toDouble(),
    height: (json['height'] as num).toDouble(),
    depth: (json['depth'] as num).toDouble(),
  );
}

class Meta {
  DateTime createdAt;
  DateTime updatedAt;
  String barcode;
  String qrCode;

  Meta({
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCode,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
    barcode: json['barcode'],
    qrCode: json['qrCode'],
  );
}

class Review {
  int rating;
  String comment;
  DateTime date;
  String reviewerName;
  String reviewerEmail;

  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    rating: json['rating'],
    comment: json['comment'],
    date: DateTime.parse(json['date']),
    reviewerName: json['reviewerName'],
    reviewerEmail: json['reviewerEmail'],
  );
}