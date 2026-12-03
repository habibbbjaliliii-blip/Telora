import 'package:flutter/material.dart';
import '../theme/telora_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phone = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ورود به Telora')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('ورود یا ایجاد حساب', style: TextStyle(
        fontSize: 24, fontWeight: FontWeight.bold, color: TeloraTheme.gold)),
      const SizedBox(height: 20),
      TextField(controller: phone, keyboardType: TextInputType.phone,
        decoration: const InputDecoration(labelText: 'شماره موبایل با کد کشور')),
      const SizedBox(height: 14),
      TextField(controller: password, obscureText: true,
        decoration: const InputDecoration(labelText: 'رمز عبور')),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(
            'ورود واقعی هنوز فعال نیست؛ ابتدا Supabase Auth و سیاست‌های امنیتی را تنظیم کنید.'))),
        child: const Text('ادامه'),
      ),
      const SizedBox(height: 10),
      const Text('این صفحه فعلاً نمایشی است. رمز عبور یا PIN را در جدول پروفایل ذخیره نکنید.',
        style: TextStyle(color: Colors.orangeAccent, fontSize: 12)),
    ]),
  );
}
