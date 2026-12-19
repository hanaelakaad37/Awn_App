part of 'notification_bloc.dart';

sealed class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationUnreadCountSuccess extends NotificationState {
  final int unreadCount;

  const NotificationUnreadCountSuccess(this.unreadCount);

  @override
  List<Object?> get props => [unreadCount];
}

class NotificationSuccess extends NotificationState {
  final List<NotificationEntity> notifications;
  final int currentPage;
  final int unreadCount;
  final bool hasMore;
  final bool isLoadingMore;
  final bool unreadOnly;

  const NotificationSuccess({
    required this.notifications,
    required this.currentPage,
    required this.unreadCount,
    required this.hasMore,
    this.isLoadingMore = false,
    this.unreadOnly = false,
  });

  NotificationSuccess copyWith({
    List<NotificationEntity>? notifications,
    int? currentPage,
    int? unreadCount,
    bool? hasMore,
    bool? isLoadingMore,
    bool? unreadOnly,
  }) {
    return NotificationSuccess(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      unreadCount: unreadCount ?? this.unreadCount,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      unreadOnly: unreadOnly ?? this.unreadOnly,
    );
  }

  @override
  List<Object?> get props => [
    notifications,
    currentPage,
    unreadCount,
    hasMore,
    isLoadingMore,
    unreadOnly,
  ];
}

class NotificationError extends NotificationState {
  final String message;

  const NotificationError(this.message);

  @override
  List<Object?> get props => [message];
}
