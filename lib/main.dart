import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'package:smart_counter/core/di/initial_binding.dart';
import 'package:smart_counter/core/routes/app_pages.dart';
import 'package:smart_counter/core/routes/app_routes.dart';
import 'package:smart_counter/objectbox.g.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initializeApp();
  runApp(const MyApp());
}

Future<void> _initializeApp() async {
  await _initializeDatabase();
}

Future<void> _initializeDatabase() async {
  final store = await openStore();
  Get.put<Store>(store);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Contador Inteligente',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        const Locale('es', 'ES'),
        const Locale('en', 'US'),
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurpleAccent,
          surface: Colors.deepPurple,
          brightness: Brightness.dark,
          onSecondary: Colors.white,
          secondary: Colors.pink,
        ),
        useMaterial3: false,
      ),
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.groups,
      getPages: AppPages.pages,
    );
  }
}
