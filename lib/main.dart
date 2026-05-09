import 'package:flutter/material.dart';
import 'package:login_page/home_page.dart';
import 'package:login_page/services/preferences_service.dart';
import 'package:login_page/show_pages.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  PreferencesService.instance.init();
  bool? showStartPagesDone = await PreferencesService.instance.getBool('show_start_pages_done');
  runApp( MyApp(showStartPagesDone: showStartPagesDone ?? false,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.showStartPagesDone});

  final bool showStartPagesDone;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          primary: Colors.pink,
          outline: Colors.grey,
        ),
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          titleMedium: TextStyle(fontSize: 20),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: showStartPagesDone? const HomePage(): const ShowPages(),
    );
  }
}
