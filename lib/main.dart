
import 'package:feri_thrift/view/Profile/notification_settings_page.dart';
import 'package:feri_thrift/view/Profile/settings_page.dart';
import 'package:feri_thrift/view/buyer/checkout_page.dart';
import 'package:feri_thrift/view/buyer/saved_searches_page.dart';
import 'package:flutter/material.dart';
import 'view/buyer/search_page.dart'; // Adjust path if needed
import 'view/buyer/cart_page.dart'; // Make sure this path is correct

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SearchPage (),
    );
  }
}
// import 'package:feri_thrift/view/Profile/notification_settings_page.dart';
// import 'package:flutter/material.dart';
// import 'services/notification_preferences_service.dart';
// import 'services/notification_service.dart';
// import 'services/notification_router.dart'; // <-- ADDED
// // import 'view/profile/notification_settings_page.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await NotificationPreferencesService.instance.load();
//   await NotificationService.instance.init(); // <-- ADDED
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       navigatorKey: NotificationRouter.navigatorKey, // <-- ADDED
//         home: NotificationSettingsPage(),  // <-- Set to test
//     );
//   }
// }


