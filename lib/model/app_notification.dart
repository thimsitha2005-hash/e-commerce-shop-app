class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String type; // 'order' | 'favorite' | 'cart' | 'info'
  final bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.type,
    this.isRead = false,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt,
    type: type,
    isRead: isRead ?? this.isRead,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': body,
    'createdAt': createdAt.toIso8601String(),
    'type': type,
    'isRead': isRead,
  };

  factory AppNotification.fromJson(Map<String, dynamic> j) => AppNotification(
    id: j['id'],
    title: j['title'],
    body: j['body'],
    createdAt: DateTime.parse(j['createdAt']),
    type: j['type'],
    isRead: j['isRead'] ?? false,
  );
}