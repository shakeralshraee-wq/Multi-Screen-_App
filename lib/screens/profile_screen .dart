
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            const SizedBox(height: 40),
            // صورة الملف الشخصي الدائرية
            const CircleAvatar(

              radius: 60,
              backgroundColor: Colors.teal,
              child: Icon(Icons.person_outline, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              'شاكر الشراعي', // اسم افتراضي
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              'shaker.alshraee@gmail.com', // بريد افتراضي
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            // بطاقة المعلومات الإضافية
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildInfoTile(Icons.phone, 'رقم الهاتف', '779209270'),
                      _buildInfoTile(Icons.location_on, 'الموقع', 'صنعاء، اليمن'),
                      _buildInfoTile(Icons.work, 'الوظيفة', 'مطور برمجيات'),
                    ],
                  ),
                ),
              ),
            ),
          ],

        ),
      ),
    );
  }

  // دالة مساعدة لإنشاء عناصر القائمة
  Widget _buildInfoTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }
}
