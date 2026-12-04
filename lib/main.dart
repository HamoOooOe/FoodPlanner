import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:workmanager/workmanager.dart';

import 'app/app_dependencies.dart';
import 'app/food_planner_app.dart';
import 'core/constants/app_sizes_utils.dart';
import 'core/prefs/preference_manager.dart';
import 'data/reminders/reminder_service_impl.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase needs google-services.json / DefaultFirebaseOptions.
  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } catch (e) {
    debugPrint('Firebase initialization skipped or failed: $e');
    firebaseReady = false;
  }

  try {
    await Workmanager().initialize(reminderCallbackDispatcher);
  } catch (e) {
    debugPrint('Workmanager initialization skipped: $e');
  }

  // Initialise the SharedPreferences singleton once — every later access
  // goes through PreferenceManager.instance (no await needed).
  final prefManager = await PreferenceManager.init();

  runApp(
    ScreenUtilPlusInit(
      designSize: const Size(
        AppSizesUtils.designWidth,
        AppSizesUtils.designHeight,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => FoodPlannerApp(
        deps: AppDependencies.production(
          prefManager: prefManager,
          firebaseReady: firebaseReady,
        ),
      ),
    ),
  );
}
