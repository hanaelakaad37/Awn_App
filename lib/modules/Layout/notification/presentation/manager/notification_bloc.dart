import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';
import 'package:awn/core/network/api_results.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/use_cases/get_notifications_usecase.dart';
import '../../domain/use_cases/get_unread_count_usecase.dart';
import '../../domain/use_cases/mark_all_notifications_as_read_usecase.dart';
import '../../domain/use_cases/mark_notification_as_read_usecase.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(NotificationInitial()) {
    on<GetNotificationsEvent>(_getNotifications);
    on<LoadMoreNotificationsEvent>(_loadMoreNotifications);
    on<GetUnreadCountEvent>(_getUnreadCount);
    on<MarkNotificationAsReadEvent>(_markNotificationAsRead);
    on<MarkAllNotificationsAsReadEvent>(_markAllNotificationsAsRead);
  }

  static const int pageSize = 20;

  Future<void> _getNotifications(
    GetNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(NotificationLoading());

    final result = await GetIt.I<GetNotificationsUseCase>()(
      unreadOnly: event.unreadOnly,
      page: event.page,
      pageSize: event.pageSize,
    );

    if (result is SuccessRequest<List<NotificationEntity>>) {
      emit(
        NotificationSuccess(
          notifications: result.data,
          currentPage: event.page,
          unreadCount: 0,
          hasMore: result.data.length == event.pageSize,
          unreadOnly: event.unreadOnly,
        ),
      );

      add(const GetUnreadCountEvent());
    } else if (result is FailureRequest) {
      emit(
        NotificationError(result.exception.message ?? 'فشل تحميل الإشعارات'),
      );
    }
  }

  Future<void> _loadMoreNotifications(
    LoadMoreNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    if (state is! NotificationSuccess) return;

    final currentState = state as NotificationSuccess;

    if (!currentState.hasMore || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final nextPage = currentState.currentPage + 1;

    final result = await GetIt.I<GetNotificationsUseCase>()(
      unreadOnly: currentState.unreadOnly,
      page: nextPage,
      pageSize: pageSize,
    );

    if (result is SuccessRequest<List<NotificationEntity>>) {
      emit(
        currentState.copyWith(
          notifications: [...currentState.notifications, ...result.data],
          currentPage: nextPage,
          hasMore: result.data.length == pageSize,
          isLoadingMore: false,
        ),
      );
    } else if (result is FailureRequest) {
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _getUnreadCount(
    GetUnreadCountEvent event,
    Emitter<NotificationState> emit,
  ) async {
    final result = await GetIt.I<GetUnreadCountUseCase>()();

    if (result is SuccessRequest<int>) {
      if (state is NotificationSuccess) {
        final currentState = state as NotificationSuccess;

        emit(currentState.copyWith(unreadCount: result.data));
      } else {
        emit(NotificationUnreadCountSuccess(result.data));
      }
    }
  }

  Future<void> _markNotificationAsRead(
    MarkNotificationAsReadEvent event,
    Emitter<NotificationState> emit,
  ) async {
    if (state is! NotificationSuccess) return;

    final currentState = state as NotificationSuccess;

    final index = currentState.notifications.indexWhere(
      (item) => item.id == event.notificationId,
    );

    if (index == -1 || currentState.notifications[index].isRead) return;

    final result = await GetIt.I<MarkNotificationAsReadUseCase>()(
      notificationId: event.notificationId,
    );

    if (result is SuccessRequest<NotificationEntity>) {
      final updatedList = List<NotificationEntity>.from(
        currentState.notifications,
      );

      if (currentState.unreadOnly) {
        updatedList.removeAt(index);
      } else {
        updatedList[index] = result.data;
      }

      emit(
        currentState.copyWith(
          notifications: updatedList,
          unreadCount: currentState.unreadCount > 0
              ? currentState.unreadCount - 1
              : 0,
        ),
      );
    }
  }

  Future<void> _markAllNotificationsAsRead(
    MarkAllNotificationsAsReadEvent event,
    Emitter<NotificationState> emit,
  ) async {
    if (state is! NotificationSuccess) return;

    final currentState = state as NotificationSuccess;

    final result = await GetIt.I<MarkAllNotificationsAsReadUseCase>()();

    if (result is SuccessRequest<int>) {
      final updatedList = currentState.notifications.map((item) {
        return NotificationEntity(
          id: item.id,
          title: item.title,
          message: item.message,
          type: item.type,
          isRead: true,
          createdAt: item.createdAt,
          readAt: item.readAt ?? DateTime.now(),
          relatedEntityId: item.relatedEntityId,
          routeKey: item.routeKey,
        );
      }).toList();

      emit(
        currentState.copyWith(
          notifications: currentState.unreadOnly ? [] : updatedList,
          unreadCount: 0,
        ),
      );
    }
  }
}
