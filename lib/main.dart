import 'package:flutter/material.dart';
import 'package:space/home_screen.dart';
import 'package:space/login.dart';
import 'package:space/planet_details_screen.dart';
import 'package:space/screens/planet_details_screen.dart'; // أضف هذا

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "Login",
      routes: {
        'Login': (context) => Login(),
        'home_screen': (context) => HomeScreen(),
        'planet_details': (context) => PlanetDetailsScreen(
          planetData: ModalRoute.of(context)!.settings.arguments
          as Map<String, dynamic>,
        ),
      },
    );
  }
}