class NotificationEntity{
  final int id;
  final String title;
  final String message;
  final String  type;
  final bool isRead;
  final DateTime createdAt;
  final DateTime? readAt;
  final int? relatedEntityId;
  final String? routeKey;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    required this.createdAt,
    this.readAt,
    this.relatedEntityId,
    this.routeKey,
  });


}
