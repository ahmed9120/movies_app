import 'package:flutter/material.dart';
import 'package:movies_app/core/routes/app_routes.dart';
import 'package:movies_app/core/routes/page_routes_name.dart';
import 'package:movies_app/core/services/local_storage_services.dart';
import 'package:movies_app/core/theme_manager/theme_manager.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageServices.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: PageRoutesName.initial,
      onGenerateRoute: AppRoutes.onGenerateRoutes,
      theme: ThemeManager.mainDarkTheme,
    );
  }
}
