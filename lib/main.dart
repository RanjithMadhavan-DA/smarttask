import 'package:flutter/material.dart';
// import '../screens/list_task.dart';
import '../screens/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'controller/theme_controller.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // VERY IMPORTANT

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.put(ThemeController());

  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MaterialApp(
        home: LoginPage(),
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          primaryColor: themeController.primaryColor.value,
          scaffoldBackgroundColor: themeController.primaryColor.value,
          appBarTheme: AppBarTheme(
            backgroundColor: themeController.primaryColor.value,
          ),
        ),
      ),
    );
  }
}
