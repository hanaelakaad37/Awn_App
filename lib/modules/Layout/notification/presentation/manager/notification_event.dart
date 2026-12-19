part of 'notification_bloc.dart';

sealed class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class GetNotificationsEvent extends NotificationEvent {
  final bool unreadOnly;
  final int page;
  final int pageSize;

  const GetNotificationsEvent({
    this.unreadOnly = false,
    this.page = 1,
    this.pageSize = 20,
  });

  @override
  List<Object?> get props => [unreadOnly, page, pageSize];
}

class LoadMoreNotificationsEvent extends NotificationEvent {
  const LoadMoreNotificationsEvent();
}

class GetUnreadCountEvent extends NotificationEvent {
  const GetUnreadCountEvent();
}

class MarkNotificationAsReadEvent extends NotificationEvent {
  final int notificationId;

  const MarkNotificationAsReadEvent({required this.notificationId});

  @override
  List<Object?> get props => [notificationId];
}

class MarkAllNotificationsAsReadEvent extends NotificationEvent {
  const MarkAllNotificationsAsReadEvent();
}
