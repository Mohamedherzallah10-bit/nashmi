# nashmi
Nashmi – Jordanian Delivery Platform

import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NishmiApp());
}

class NishmiApp extends StatelessWidget {
  const NishmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'نشمي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF142B4A),
          primary: const Color(0xFF142B4A),
          secondary: const Color(0xFFFF8A00),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: RoleSelectionPage(),
      ),
    );
  }
}

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  static const navy = Color(0xFF142B4A);
  static const orange = Color(0xFFFF8A00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(
                  Icons.delivery_dining,
                  color: orange,
                  size: 100,
                ),
                const SizedBox(height: 12),
                const Text(
                  'نشمي',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'يلا يا نشمي... طلبك بالطريق!',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 45),
                const Text(
                  'كيف بدك تستخدم نشمي؟',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 22),
                _roleButton(
                  context,
                  icon: Icons.person,
                  title: 'أنا زبون',
                  subtitle: 'اطلب من المطاعم والمتاجر',
                  role: 'زبون',
                ),
                _roleButton(
                  context,
                  icon: Icons.delivery_dining,
                  title: 'أنا كابتن',
                  subtitle: 'استقبل الطلبات واشتغل معنا',
                  role: 'كابتن',
                ),
                _roleButton(
                  context,
                  icon: Icons.storefront,
                  title: 'مطعم أو متجر',
                  subtitle: 'اعرض منتجاتك واستقبل الطلبات',
                  role: 'مطعم أو متجر',
                ),
                const SizedBox(height: 18),
                const Text(
                  'الأردن • دينار أردني JOD',
                  style: TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String role,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 13),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Directionality(
                textDirection: TextDirection.rtl,
                child: RoleHomePage(role: role),
              ),
            ),
          );
        },
        child: Row(
          children: [
            Icon(icon, size: 34, color: orange),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 17),
          ],
        ),
      ),
    );
  }
}

class RoleHomePage extends StatelessWidget {
  final String role;

  const RoleHomePage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF142B4A),
        foregroundColor: Colors.white,
        title: Text('نشمي - $role'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'أهلاً بك، $role!',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text('خلينا نبدأ مشوارنا مع نشمي.'),
          const SizedBox(height: 25),
          if (role == 'زبون') ...[
            _service(Icons.restaurant, 'المطاعم'),
            _service(Icons.storefront, 'المتاجر'),
            _service(Icons.inventory_2, 'طلبات البوكس'),
          ],
          if (role == 'كابتن') ...[
            _service(Icons.assignment, 'الطلبات المتاحة'),
            _service(Icons.account_balance_wallet, 'محفظة البوكس'),
            _service(Icons.history, 'سجل التوصيلات'),
          ],
          if (role == 'مطعم أو متجر') ...[
            _service(Icons.add_shopping_cart, 'إدارة المنتجات'),
            _service(Icons.receipt_long, 'طلبات الزبائن'),
            _service(Icons.bar_chart, 'المبيعات'),
          ],
          const SizedBox(height: 20),
          const Text(
            'هذه واجهة أولية. تسجيل الدخول والطلبات الحقيقية '
            'وقاعدة البيانات ستضاف في الملفات التالية.',
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _service(IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFF8A00), size: 30),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
