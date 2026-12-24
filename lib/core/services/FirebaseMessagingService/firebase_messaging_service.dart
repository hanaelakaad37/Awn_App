import 'dart:convert';
import 'dart:io';
import 'package:awn/core/auth_handler/auth_handler_interface.dart';
import 'package:awn/modules/Layout/notification/domain/use_cases/register_fcm_token_use_case.dart';
import 'package:awn/modules/Layout/notification/domain/use_cases/unregister_fcm_token_use_case.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';

import '../../../firebase_options.dart';
import '../../navigation/app_navigation.dart';
import '../../routes/app_routes.dart';

// Notification Channel

const String notificationChannelId = 'awn_notifications';

const AndroidNotificationChannel notificationChannel =
AndroidNotificationChannel(
  notificationChannelId,
  'Awn Notifications',
  description: 'Notifications for Awn application',
  importance: Importance.max,
);

const String notificationIcon = 'ic_stat_awn';

// Background Handler
/// top level function when it close in background
@pragma('vm:entry-point')
Future<void> firebaseBackgroundMessageHandler(
    RemoteMessage message,
    ) async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint('========== BACKGROUND MESSAGE ==========');
  debugPrint('Message ID: ${message.messageId}');
  debugPrint('Notification: ${message.notification?.title}');
  debugPrint('Data: ${message.data}');

  if (message.notification != null) return;

  if (!Platform.isAndroid) return;

  final title = message.data['title']?.toString();
  final body = message.data['body']?.toString();

  if ((title == null || title.isEmpty) &&
      (body == null || body.isEmpty)) {
    return;
  }

  final localNotifications = FlutterLocalNotificationsPlugin();

  const initializationSettings = InitializationSettings(
    android: AndroidInitializationSettings(notificationIcon),
  );

  await localNotifications.initialize(
    settings: initializationSettings,
  );

  final androidPlugin = localNotifications
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();

  await androidPlugin?.createNotificationChannel(
    notificationChannel,
  );

  await localNotifications.show(
    id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
    title: title ?? 'عَوْن',
    body: body ?? '',
    notificationDetails: const NotificationDetails(
      android: AndroidNotificationDetails(
        notificationChannelId,
        'Awn Notifications',
        channelDescription: 'Notifications for Awn application',
        importance: Importance.max,
        priority: Priority.high,
        icon: notificationIcon,
      ),
    ),
    payload: jsonEncode(message.data),
  );

  debugPrint('Background local notification displayed.');
}

// FCM Service

class FcmServices {
  FcmServices._();

  static final FcmServices instance = FcmServices._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  final AuthHandlerInterface _authStorage =
  GetIt.I<AuthHandlerInterface>();

  final Uuid _uuid = const Uuid();

  bool _isInitialized = false;
  bool _isNavigationReady = false;
  bool _isListeningToTokenChanges = false;
  bool _isRegisteringToken = false;

  Map<String, dynamic>? _pendingNotification;

  // Initialization

  Future<void> init() async {
    if (_isInitialized) return;

    await _initializeLocalNotifications();

    await requestPermission();

    await _messaging.setForegroundNotificationPresentationOptions(
      alert: false,
      badge: false,
      sound: false,
    );

    FirebaseMessaging.onMessage.listen(
      _handleForegroundMessage,
    );

    FirebaseMessaging.onMessageOpenedApp.listen(
      _handleRemoteNotificationTap,
    );

    final localLaunchDetails = await _localNotifications
        .getNotificationAppLaunchDetails();

    if (localLaunchDetails?.didNotificationLaunchApp ?? false) {
      final payload =
         localLaunchDetails?.notificationResponse?.payload;

      _handleLocalNotificationTap(payload);
    }

    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      _handleRemoteNotificationTap(initialMessage);
    }

    _isInitialized = true;

    await getFcmToken();

    listenToTokenChanges();

    await registerDeviceToken();

    debugPrint('FCM Service Initialized Successfully.');
  }

  // Local Notifications Initialization

  Future<void> _initializeLocalNotifications() async {
    const androidSettings =
    AndroidInitializationSettings(notificationIcon);

    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        _handleLocalNotificationTap(response.payload);
      },
    );

    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      notificationChannel,
    );

    debugPrint('Local Notifications Initialized.');
  }

  // Foreground Messages

  Future<void> _handleForegroundMessage(
      RemoteMessage message,
      ) async {
    debugPrint('========== FOREGROUND MESSAGE ==========');
    debugPrint('Message ID: ${message.messageId}');
    debugPrint(
      'Notification Title: ${message.notification?.title}',
    );
    debugPrint(
      'Notification Body: ${message.notification?.body}',
    );
    debugPrint('Message Data: ${message.data}');

    try {
      final notification = message.notification;

      final title = (
          notification?.title ?? message.data['title']?.toString()
      )?.trim();

      final body = (
          notification?.body ?? message.data['body']?.toString()
      )?.trim();

      final hasTitle = title != null && title.isNotEmpty;
      final hasBody = body != null && body.isNotEmpty;

      if (!hasTitle && !hasBody) {
        debugPrint(
          'Foreground message has no title or body.',
        );
        return;
      }

      final details = NotificationDetails(
        android: const AndroidNotificationDetails(
          notificationChannelId,
          'Awn Notifications',
          channelDescription: 'Notifications for Awn application',
          importance: Importance.max,
          priority: Priority.high,
          icon: notificationIcon,
          playSound: true,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );

      await _localNotifications.show(
        id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
        title: hasTitle ? title : null,
        body: hasBody ? body : null,
        notificationDetails: details,
        payload: jsonEncode(_getNotificationData(message)),
      );

      debugPrint('Foreground local notification displayed.');
    } catch (e, stackTrace) {
      debugPrint('Foreground Notification Error: $e');
      debugPrintStack(stackTrace: stackTrace);
    }
  }


  // Notification Tap Handling

  void _handleRemoteNotificationTap(RemoteMessage message) {
    debugPrint('Remote notification tapped.');

    _pendingNotification = _getNotificationData(message);

    _navigateToPendingNotification();
  }

  void _handleLocalNotificationTap(String? payload) {
    debugPrint('Local notification tapped.');

    if (payload == null || payload.isEmpty) return;

    try {
      final decoded = jsonDecode(payload);

      if (decoded is Map) {
        _pendingNotification = Map<String, dynamic>.from(decoded);

        _navigateToPendingNotification();
      }
    } catch (e) {
      debugPrint('Notification Payload Error: $e');
    }
  }

  Map<String, dynamic> _getNotificationData(
      RemoteMessage message,
      ) {
    return {
      ...message.data,
      'title':
      message.notification?.title ??
          message.data['title'] ??
          'عَوْن',
      'body':
      message.notification?.body ??
          message.data['body'] ??
          '',
      'messageId': message.messageId ?? '',
    };
  }

  // Navigation

  void markNavigationReady() {
    _isNavigationReady = true;

    _navigateToPendingNotification();
  }

  void markNavigationNotReady() {
    _isNavigationReady = false;
  }

  void clearPendingNotification() {
    _pendingNotification = null;
  }

  void _navigateToPendingNotification() {
    if (!_isNavigationReady) return;

    if (_pendingNotification == null) return;

    final navigator = navigatorKey.currentState;

    if (navigator == null) return;

    final notificationData = _pendingNotification!;

    _pendingNotification = null;

    navigator.pushNamed(
      AppRoutes.notification,
      arguments: notificationData,
    );
  }

  // Permission


  Future<NotificationSettings> requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (Platform.isAndroid) {
      final androidPlugin = _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();
    }

    debugPrint(
      'Notification Permission: ${settings.authorizationStatus}',
    );

    return settings;
  }

  // FCM Token

  Future<String?> getFcmToken() async {
    try {
      final token = await _messaging.getToken();

      debugPrint(
        token == null
            ? 'FCM Token is not available.'
            : 'FCM Token: $token',
      );

      return token;
    } catch (e) {
      debugPrint('Get FCM Token Error: $e');

      return null;
    }
  }

  // Device ID

  Future<String> _getOrCreateDeviceId() async {
    String? deviceId = await _authStorage.getDeviceId();

    if (deviceId == null || deviceId.isEmpty) {
      deviceId = _uuid.v4();

      await _authStorage.saveDeviceId(deviceId);
    }

    return deviceId;
  }

  // Platform

  int get _platform {
    if (Platform.isAndroid) return 1;
    if (Platform.isIOS) return 2;

    return 3;
  }

  // Register FCM Token

  Future<void> registerDeviceToken({
    String? token,
  }) async {
    if (_isRegisteringToken) return;

    _isRegisteringToken = true;

    try {
      final isAuthenticated =
      await _authStorage.isAuthenticated();

      if (!isAuthenticated) {
        debugPrint(
          'FCM registration skipped: user is not authenticated.',
        );
        return;
      }

      final currentToken = token ?? await getFcmToken();

      if (currentToken == null || currentToken.isEmpty) {
        debugPrint('FCM registration skipped: token unavailable.');
        return;
      }

      final deviceId = await _getOrCreateDeviceId();

      final result =
      await GetIt.I<RegisterFcmTokenUseCase>()(
        fcmToken: currentToken,
        platform: _platform,
        deviceId: deviceId,
      );

      if (result is SuccessRequest<void>) {
        await _authStorage.saveFcmToken(currentToken);

        debugPrint('FCM Token registered successfully.');
      } else {
        debugPrint('FCM Token registration failed.');
      }
    } catch (e, stackTrace) {
      debugPrint('Register FCM Token Error: $e');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isRegisteringToken = false;
    }
  }


  // Unregister FCM Token
  // Call before clearing authentication tokens.


  Future<void> unregisterCurrentDeviceToken() async {
    try {
      final isAuthenticated =
      await _authStorage.isAuthenticated();

      if (!isAuthenticated) return;

      final savedToken = await _authStorage.getFcmToken();

      if (savedToken == null || savedToken.isEmpty) {
        debugPrint('No saved FCM Token to unregister.');
        return;
      }

      final result =
      await GetIt.I<UnregisterFcmTokenUseCase>()(
        fcmToken: savedToken,
      );

      if (result is SuccessRequest<void>) {
        // Clear only the saved FCM token.
        // Keep Device ID for future sessions.
        await _authStorage.saveFcmToken('');

        debugPrint('FCM Token unregistered successfully.');
      } else {
        debugPrint('FCM Token unregistration failed.');
      }
    } catch (e, stackTrace) {
      debugPrint('Unregister FCM Token Error: $e');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  // Token Refresh

  void listenToTokenChanges() {
    if (_isListeningToTokenChanges) return;

    _isListeningToTokenChanges = true;

    _messaging.onTokenRefresh.listen((newToken) async {
      debugPrint('FCM Token Changed.');

      final isAuthenticated =
      await _authStorage.isAuthenticated();

      if (!isAuthenticated) {
        debugPrint(
          'Token refresh registration skipped: user is not authenticated.',
        );
        return;
      }

      await registerDeviceToken(token: newToken);
    });
  }


  // Topics

  Future<void> subscribeToTopic(String topic) async {
    await _messaging.subscribeToTopic(topic);
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging.unsubscribeFromTopic(topic);
  }
}
