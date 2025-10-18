import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_page.dart';
import 'screens/signup_page.dart';
import 'screens/home_screen.dart';
import 'screens/schedule_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('loggedIn') ?? false;

  final initialRoute = isLoggedIn ? HomeScreen.routeName : RegisterScreen.routeName;

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  static const String title = "Gestion Emploi";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: initialRoute,
      routes: {
        RegisterScreen.routeName: (_) =>  const RegisterScreen(),
        LoginScreen.routeName: (_) =>  const LoginScreen(),
        HomeScreen.routeName: (_) =>  const HomeScreen(),
        ScheduleScreen.routeName: (_) =>  const ScheduleScreen(),
        
      },
    );
  }
}
