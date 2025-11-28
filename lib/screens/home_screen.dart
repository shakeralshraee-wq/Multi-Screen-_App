
// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'profile_screen .dart';
import 'settings_screen .dart'; 


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'),
        backgroundColor: Colors.indigo,
        elevation: 8, // إضافة ظل لشريط التطبيق
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // تصميم بطاقة (Card) لزر الإعدادات

              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.settings, color: Colors.blueGrey, size: 30),
                    title: const Text('الإعدادات', style: TextStyle(fontSize: 20)),
                    subtitle: const Text('تغيير تفضيلات التطبيق'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(builder: (context) => const SettingsScreen()),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // تصميم بطاقة (Card) لزر الملف الشخصي
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.teal, size: 30),

                    title: const Text('الملف الشخصي', style: TextStyle(fontSize: 20)),
                    subtitle: const Text('عرض معلومات المستخدم'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProfileScreen()),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

  }
}
