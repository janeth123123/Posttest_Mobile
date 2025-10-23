// lib/main.dart
import 'package:flutter/material.dart';
import 'pages/sign_in_page.dart';
import 'pages/home_page.dart';
import 'pages/detail_page.dart';
import 'models/antique_clock.dart';

void main() => runApp(const AntiqueClockApp());

class AntiqueClockApp extends StatelessWidget {
  const AntiqueClockApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventaris Jam Antik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.brown[50],
        appBarTheme: const AppBarTheme(backgroundColor: Colors.brown, foregroundColor: Colors.white),
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: const TextStyle(color: Colors.brown),
          border: OutlineInputBorder(borderSide: const BorderSide(color: Colors.brown)),
          focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Colors.brown, width: 2)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown[800],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SignInPage(),
        '/home': (context) =>  HomePage(),
        '/detail': (context) => DetailPage(clock: ModalRoute.of(context)!.settings.arguments as AntiqueClock),
      },
    );
  }
}