import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../theme/telora_theme.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String locale = 'fa';

  @override
  Widget build(BuildContext context) {
    final rtl = locale == 'fa' || locale == 'ps';
    String t(String key) => AppStrings.get(locale, key);
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TELORA', style: TextStyle(
            color: TeloraTheme.gold, fontWeight: FontWeight.w900, letterSpacing: 2)),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButton<String>(
                value: locale,
                dropdownColor: TeloraTheme.navyLight,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'fa', child: Text('فارسی')),
                  DropdownMenuItem(value: 'ps', child: Text('دری')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                ],
                onChanged: (v) => setState(() => locale = v ?? 'fa'),
              ),
            )
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(t('welcome'), style: const TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: TeloraTheme.cream)),
            const SizedBox(height: 6),
            Text(t('subtitle'), style: const TextStyle(color: TeloraTheme.gold)),
            const SizedBox(height: 22),
            Card(child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t('balance'), style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                const Text('0.00', style: TextStyle(
                  color: TeloraTheme.gold, fontSize: 34, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text('Demo • USD', style: TextStyle(color: Colors.white54)),
              ]),
            )),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.35,
              children: [
                _tile(Icons.phone_android, t('recharge')),
                _tile(Icons.wifi, t('internet')),
                _tile(Icons.account_balance_wallet, t('wallet')),
                _tile(Icons.swap_horiz, t('transfer')),
                _tile(Icons.grid_view, t('services')),
                _tile(Icons.receipt_long, t('orders')),
              ],
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const LoginScreen())),
              icon: const Icon(Icons.person_add_alt_1),
              label: Text(t('login')),
            ),
            const SizedBox(height: 14),
            Text(t('demo'), textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.orangeAccent, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label) => Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$label — به‌زودی پس از اتصال سرویس فعال می‌شود'))),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: TeloraTheme.gold, size: 29),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        ]),
      ),
    ),
  );
}
