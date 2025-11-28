



import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // استيراد الصفحة الرئيسية

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi Screen App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,

      ),
      // الواجهة الافتراضية للتطبيق
      home: const HomeScreen(),
    );
  }
}
