import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vdzu/app.dart';
import 'package:vdzu/core/services/firestore_service.dart';
import 'package:vdzu/core/services/notification_service.dart';
import 'package:vdzu/core/theme/theme_provider.dart';
import 'package:vdzu/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (DefaultFirebaseOptions.hasConfiguredOptions) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } else {
    // Falls back to native google-services.json on Android when --dart-define
    // options are omitted.
    await Firebase.initializeApp();
  }

  FirestoreConfigurator.configurePersistence(FirebaseFirestore.instance);

  final prefs = await SharedPreferences.getInstance();
  final notificationService = NotificationService(
    FlutterLocalNotificationsPlugin(),
  );
  await notificationService.initialize();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        notificationServiceProvider.overrideWithValue(notificationService),
      ],
      child: const VdzuApp(),
    ),
  );
}
