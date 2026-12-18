
import 'package:flutter/material.dart';

void main() => runApp(const NishmiApp());

const navy = Color(0xFF14243A);
const orange = Color(0xFFFF8A32);
const bg = Color(0xFFF5F6F8);

class NishmiApp extends StatelessWidget {
  const NishmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نشمي',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: orange),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
        ),
      ),
      home: const NishmiHome(),
    );
  }
}

class NishmiHome extends StatefulWidget {
  const NishmiHome({super.key});

  @override
  State<NishmiHome> createState() => _NishmiHomeState();
}

class _NishmiHomeState extends State<NishmiHome> {
  String role = 'عميل';
  int tab = 0;
  int boxWallet = 10;
  int points = 120;
  double captainBalance = 0;
  final List<String> orders = [];
  final List<String> captainOrders = [
    'طلب مطعم - 2.5 كم',
    'طلب متجر - 4 كم',
    'طلب بوكس - 3 كم',
  ];

  final restaurants = [
    {'name': 'مطعم النشمي', 'food': 'وجبات ومشاوي', 'price': '2.50'},
    {'name': 'بيت الشاورما', 'food': 'شاورما ووجبات', 'price': '1.75'},
    {'name': 'مطبخ الدار', 'food': 'أكلات بيتية', 'price': '2.00'},
  ];

  final products = [
    {'name': 'وجبة شاورما', 'price': '3.00'},
    {'name': 'وجبة مشاوي', 'price': '6.50'},
    {'name': 'وجبة برغر', 'price': '4.00'},
    {'name': 'وجبة دجاج', 'price': '5.00'},
  ];

  void message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value)),
    );
  }

  void createOrder(String name) {
    setState(() {
      orders.add(name);
      points += 10;
    });
    message('تم إنشاء طلب تجريبي بنجاح');
  }

  void switchRole(String value) {
    setState(() {
      role = value;
      tab = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = role == 'عميل'
        ? [customerPage(), customerOrders(), customerAccount()]
        : role == 'كابتن'
            ? [captainPage(), captainWallet(), captainAccount()]
            : role == 'متجر'
                ? [shopPage(), shopOrders(), shopAccount()]
                : [adminPage(), adminFinance(), adminSettings()];

    final labels = role == 'عميل'
        ? ['الرئيسية', 'طلباتي', 'حسابي']
        : role == 'كابتن'
            ? ['الطلبات', 'محفظتي', 'حسابي']
            : role == 'متجر'
                ? ['المتجر', 'الطلبات', 'حسابي']
                : ['الرئيسية', 'المالية', 'الإعدادات'];

    final icons = role == 'عميل'
        ? [Icons.home, Icons.receipt_long, Icons.person]
        : role == 'كابتن'
            ? [Icons.delivery_dining, Icons.account_balance_wallet, Icons.person]
            : role == 'متجر'
                ? [Icons.store, Icons.receipt, Icons.person]
                : [Icons.dashboard, Icons.payments, Icons.settings];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'نشمي',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          actions: [
            IconButton(
              onPressed: () => message('لا توجد إشعارات جديدة'),
              icon: const Icon(Icons.notifications_none),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.swap_horiz),
              onSelected: switchRole,
              itemBuilder: (context) => [
                for (final r in ['عميل', 'كابتن', 'متجر', 'مالك'])
                  PopupMenuItem(value: r, child: Text('الدخول كـ $r')),
              ],
            ),
          ],
        ),
        body: IndexedStack(index: tab, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: List.generate(
            labels.length,
            (i) => NavigationDestination(
              icon: Icon(icons[i]),
              label: labels[i],
            ),
          ),
        ),
      ),
    );
  }

  // CUSTOMER

  Widget customerPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        hero(),
        const SizedBox(height: 20),
        sectionTitle('شو حاب تطلب اليوم؟'),
        serviceTile('المطاعم', Icons.restaurant, () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => restaurantPage()),
          );
        }),
        serviceTile('المتاجر', Icons.store, () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => storesPage()),
          );
        }),
        serviceTile('طلبات البوكس', Icons.inventory_2, () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => boxPage()),
          );
        }),
        const SizedBox(height: 15),
        sectionTitle('نقاط الولاء'),
        infoCard('رصيد نقاطك: $points نقطة', Icons.stars),
        infoCard('استبدل نقاطك بخصومات على الطلبات', Icons.discount),
      ],
    );
  }

  Widget hero() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('يلا يا نشمي...', style: TextStyle(color: orange, fontSize: 20)),
          SizedBox(height: 8),
          Text(
            'طلبك بالطريق!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 29,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'من المطعم للبيت، النشمي معك.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget restaurantPage() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('المطاعم')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final r in restaurants)
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFFE3CC),
                    child: Icon(Icons.restaurant, color: orange),
                  ),
                  title: Text(r['name']!),
                  subtitle: Text('${r['food']} • توصيل ${r['price']} د.أ'),
                  trailing: const Icon(Icons.arrow_back_ios),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => menuPage(r['name']!),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget menuPage(String restaurant) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(restaurant)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final p in products)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.fastfood, color: orange, size: 32),
                  title: Text(p['name']!),
                  subtitle: Text('${p['price']} د.أ'),
                  trailing: ElevatedButton(
                    onPressed: () => createOrder('${p['name']} من $restaurant'),
                    child: const Text('اطلب'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget storesPage() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('المتاجر')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final name in ['سوبرماركت النشمي', 'متجر الإلكترونيات', 'الصيدلية'])
              serviceTile(name, Icons.storefront, () {
                createOrder('طلب من $name');
              }),
          ],
        ),
      ),
    );
  }

  Widget boxPage() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('طلبات البوكس')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            infoCard('خدمة توصيل الأغراض بين الأشخاص', Icons.inventory_2),
            infoCard('الوزن الأقصى: 10 كغم', Icons.scale),
            infoCard('يمنع إرسال المواد المحظورة أو الخطرة', Icons.warning),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => createOrder('طلب بوكس تجريبي'),
              icon: const Icon(Icons.add),
              label: const Text('إنشاء طلب بوكس تجريبي'),
            ),
          ],
        ),
      ),
    );
  }

  Widget customerOrders() {
    return simpleListPage(
      'طلباتي',
      orders,
      'لا توجد طلبات حتى الآن',
      Icons.receipt_long,
    );
  }

  Widget customerAccount() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('حساب العميل'),
        infoCard('نقاط الولاء: $points', Icons.stars),
        serviceTile('العناوين المحفوظة', Icons.location_on, () => message('قريباً')),
        serviceTile('الشكاوى والمساعدة', Icons.support_agent, () => message('قريباً')),
        serviceTile('اللغة والإعدادات', Icons.settings, () => message('قريباً')),
      ],
    );
  }

  // CAPTAIN

  Widget captainPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('أهلاً يا نشمي كابتن'),
        infoCard('طلبات التوصيل المتاحة', Icons.delivery_dining),
        for (final order in captainOrders)
          Card(
            child: ListTile(
              title: Text(order),
              subtitle: const Text('طلب تجريبي - بانتظار كابتن'),
              trailing: ElevatedButton(
                onPressed: () {
                  setState(() {
                    captainOrders.remove(order);
                    captainBalance += 1.15;
                  });
                  message('قبلت الطلب التجريبي');
                },
                child: const Text('قبول'),
              ),
            ),
          ),
        infoCard('لا يتم احتساب عمولة منصة على الطلبات العادية في هذا النموذج', Icons.info),
      ],
    );
  }

  Widget captainWallet() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('محفظة الكابتن'),
        infoCard('أجور توصيل تجريبية: ${captainBalance.toStringAsFixed(2)} د.أ', Icons.wallet),
        const SizedBox(height: 15),
        sectionTitle('محفظة طلبات البوكس'),
        infoCard('رصيد البوكس: $boxWallet د.أ', Icons.inventory),
        for (final amount in [5, 10, 20, 50])
          serviceTile('شحن المحفظة $amount د.أ', Icons.add_card, () {
            setState(() => boxWallet += amount);
            message('تمت إضافة رصيد تجريبي');
          }),
        const Text('الرصيد التجريبي لا يمثل أموالاً حقيقية.'),
      ],
    );
  }

  Widget captainAccount() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('ملف الكابتن'),
        infoCard('نوع المركبة: غير محدد', Icons.two_wheeler),
        serviceTile('بيانات التسجيل والوثائق', Icons.badge, () => message('قريباً')),
        serviceTile('اتفاقية الكابتن', Icons.description, () => message('قريباً')),
        serviceTile('الدعم', Icons.support_agent, () => message('قريباً')),
      ],
    );
  }

  // SHOP

  Widget shopPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('لوحة المتجر'),
        infoCard('إدارة المتجر وقائمة المنتجات', Icons.store),
        serviceTile('إضافة منتج', Icons.add_box, () => message('إضافة المنتجات قريباً')),
        serviceTile('ساعات العمل', Icons.access_time, () => message('تعديل ساعات العمل قريباً')),
        serviceTile('العروض والخصومات', Icons.local_offer, () => message('إدارة العروض قريباً')),
        serviceTile('طلبات البوكس', Icons.inventory_2, () => message('إضافة طلب بوكس قريباً')),
      ],
    );
  }

  Widget shopOrders() {
    return simpleListPage(
      'طلبات المتجر',
      orders,
      'لا توجد طلبات جديدة',
      Icons.receipt,
    );
  }

  Widget shopAccount() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('حساب المتجر'),
        infoCard('التسوية الشهرية: تجريبية', Icons.payments),
        serviceTile('بيانات المتجر', Icons.store, () => message('قريباً')),
        serviceTile('الاتفاقية والعمولات', Icons.description, () => message('قريباً')),
      ],
    );
  }

  // OWNER / ADMIN

  Widget adminPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        profileHeader('لوحة تحكم المالك'),
        infoCard('مرحباً بك في إدارة نشمي', Icons.admin_panel_settings),
        infoCard('التحكم بالحسابات والطلبات والإعدادات', Icons.dashboard),
        serviceTile('إدارة العملاء', Icons.people, () => message('إدارة العملاء قريباً')),
        serviceTile('إدارة الكباتن', Icons.delivery_dining, () => message('إدارة الكباتن قريباً')),
        serviceTile('إدارة المتاجر', Icons.store, () => message('إدارة المتاجر قريباً')),
        serviceTile('الطلبات والشكاوى', Icons.receipt_long, () => message('قريباً')),
      ],
    );
  }

  Widget adminFinance() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('الإدارة المالية'),
        infoCard('إدارة عمولات نشمي', Icons.percent),
        infoCard('التسويات الشهرية للمتاجر', Icons.payments),
        infoCard('أجور الكباتن', Icons.delivery_dining),
        infoCard('عمولات طلبات البوكس منفصلة', Icons.inventory_2),
        const Text('الأرقام والعمليات هنا توضيحية فقط.'),
      ],
    );
  }

  Widget adminSettings() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('إعدادات المنصة'),
        serviceTile('العمولات والرسوم', Icons.percent, () => message('الإعدادات قريباً')),
        serviceTile('الاشتراكات Free / VIP / Pro', Icons.workspace_premium, () => message('قريباً')),
        serviceTile('العروض والخصومات', Icons.local_offer, () => message('قريباً')),
        serviceTile('سياسة الإلغاء والإرجاع', Icons.assignment_return, () => message('قريباً')),
        serviceTile('إعدادات التوصيل والمسافات', Icons.map, () => message('قريباً')),
      ],
    );
  }

  // SHARED WIDGETS

  Widget profileHeader(String title) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: orange,
            child: Icon(Icons.person, color: navy),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget infoCard(String title, IconData icon) {
    return Card(
      elevation: 0,
      child: ListTile(
        leading: Icon(icon, color: orange, size: 30),
        title: Text(title),
      ),
    );
  }

  Widget serviceTile(String title, IconData icon, VoidCallback action) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFFE8D8),
          child: Icon(icon, color: navy),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_back_ios, size: 16),
        onTap: action,
      ),
    );
  }

  Widget simpleListPage(
    String title,
    List<String> items,
    String empty,
    IconData icon,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle(title),
        if (items.isEmpty)
          Center(
            child: Column(
              children: [
                Icon(icon, size: 65, color: orange),
                const SizedBox(height: 10),
                Text(empty),
              ],
            ),
          ),
        for (final item in items)
          Card(
            child: ListTile(
              leading: Icon(icon, color: orange),
              title: Text(item),
              subtitle: const Text('حالة الطلب: تجريبي'),
            ),
          ),
      ],
    );
  }
}
