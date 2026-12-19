import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.title,
    required super.message,
    required super.type,
    required super.isRead,
    required super.createdAt,
    super.readAt,
    super.relatedEntityId,
    super.routeKey,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as int,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ,
      isRead: json['isRead'] as bool,
      createdAt: DateTime.parse(json['createdAt']),
      readAt: json['readAt'] != null ? DateTime.parse(json['readAt']) : null,
      relatedEntityId: json['relatedEntityId'],
      routeKey: json['routeKey'],
    );
  }
}
