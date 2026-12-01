class OrderItem {
  final int productId;
  final String title;
  final String image;
  final double price;
  final int qty;

  OrderItem({
    required this.productId,
    required this.title,
    required this.image,
    required this.price,
    required this.qty,
  });

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'title': title,
    'image': image,
    'price': price,
    'qty': qty,
  };

  factory OrderItem.fromJson(Map<String, dynamic> j) => OrderItem(
    productId: j['productId'],
    title: j['title'],
    image: j['image'],
    price: j['price'],
    qty: j['qty'],
  );
}

class Order {
  final String id;
  final DateTime createdAt;
  final String name;
  final String phone;
  final String address;
  final String payment;
  final double shipping;
  final double total;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.phone,
    required this.address,
    required this.payment,
    required this.shipping,
    required this.total,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'name': name,
    'phone': phone,
    'address': address,
    'payment': payment,
    'shipping': shipping,
    'total': total,
    'items': items.map((e) => e.toJson()).toList(),
  };

  factory Order.fromJson(Map<String, dynamic> j) => Order(
    id: j['id'],
    createdAt: DateTime.parse(j['createdAt']),
    name: j['name'],
    phone: j['phone'],
    address: j['address'],
    payment: j['payment'],
    shipping: (j['shipping'] as num).toDouble(),
    total: (j['total'] as num).toDouble(),
    items: (j['items'] as List)
        .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}