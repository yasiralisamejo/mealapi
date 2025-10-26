import 'dart:js_interop';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practic/pages/api.dart';
import 'package:practic/pages/api2.dart';
import 'package:practic/pages/home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        fontFamily: GoogleFonts.cookie().fontFamily,
        brightness: Brightness.dark,
        appBarTheme: AppBarTheme(
          foregroundColor: Colors.amber,
          toolbarHeight: 60.2,
          backgroundColor: Colors.black45,
          elevation: 10.0,
          shadowColor: Colors.amber,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.amber,
            fontFamily: GoogleFonts.cookie().fontFamily,
            fontWeight: FontWeight.bold,
            letterSpacing: 4.0,
            fontSize: 30.0,
          ),
          actionsPadding: EdgeInsets.symmetric(horizontal: 15.0),
        ),
      ),

      // home: HomePage(),
      home: Api2Page(),
    );
  }
}

  