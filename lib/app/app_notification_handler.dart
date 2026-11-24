import 'package:go_router/go_router.dart';

import '../core/router/routes.dart';
import '../data/reminders/notification_helper.dart';

/// Manages deep-link navigation triggered by push notification taps.
class AppNotificationHandler {
  const AppNotificationHandler._();

  /// Notification tap opens `/meal/<id>` (warm start and cold start).
  static Future<void> setup({
    required NotificationHelper? helper,
    required GoRouter router,
  }) async {
    if (helper == null) return;

    void openPayload(String? payload) {
      if (payload == null || !payload.startsWith('/meal/')) return;
      void go() => router.push(payload);

      if (router.routerDelegate.currentConfiguration.uri.path != Routes.splash) {
        go();
        return;
      }

      // Cold start: wait until the splash has routed on.
      void listener() {
        if (router.routerDelegate.currentConfiguration.uri.path != Routes.splash) {
          router.routerDelegate.removeListener(listener);
          go();
        }
      }

      router.routerDelegate.addListener(listener);
    }

    await helper.init(onTap: openPayload);
    final launch = await helper.launchPayload();
    if (launch != null) openPayload(launch);
  }
}
