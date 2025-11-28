// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        backgroundColor: Colors.blueGrey,
      ),
      body: ListView(
        // استخدام ListView للتمرير
        children: <Widget>[
          // خيار 1: الإشعارات
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('الإشعارات'),

            trailing: Switch(
              value: true,
              onChanged: (bool newValue) {},
            ), // زر تحويل
          ),
          const Divider(), // فاصل بين العناصر
          // خيار 2: اللغة
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('اللغة'),
            subtitle: const Text('العربية'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
          const Divider(),
          // خيار 3: المظهر
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('المظهر'),
            subtitle: const Text('الوضع الداكن'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
