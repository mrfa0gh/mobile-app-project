import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: SplashPage()));

// 1. شاشة الترحيب (Splash Page)
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.cake, size: 100, color: Colors.white),
          // تم استخدام الفونت هنا
          const Text("Sweets Store",
              style: TextStyle(
                  fontFamily: 'Playwrite',
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (ctx) => const SweetsHome())),
            child: const Text("دخول المتجر"),
          ),
        ]),
      ),
    );
  }
}

// 2. الواجهة الرئيسية (SweetsHome)
class SweetsHome extends StatefulWidget {
  const SweetsHome({super.key});
  @override
  State<SweetsHome> createState() => _SweetsHomeState();
}

class _SweetsHomeState extends State<SweetsHome> {
  Map<int, int> cart = {}; // تخزين المنتجات (رقم المنتج : الكمية)
  final List<Map<String, String>> items = [
    {"n": "Basbousa", "p": "120", "img": "assets/images/b1.png"},
    {"n": "Cake", "p": "350", "img": "assets/images/b2.png"},
    {"n": "Konafa", "p": "180", "img": "assets/images/b3.png"},
    {"n": "Donuts", "p": "50", "img": "assets/images/b4.png"},
  ];

  double get total => cart.entries
      .fold(0, (sum, e) => sum + (double.parse(items[e.key]['p']!) * e.value));

  void showCart() {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (ctx) => StatefulBuilder(
              builder: (ctx, setUI) => Container(
                height: 500,
                padding: const EdgeInsets.all(15),
                child: Column(children: [
                  const Text("السلة",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Divider(),
                  Expanded(
                      child: ListView(
                          children: cart.keys
                              .map((i) => ListTile(
                                    title: Text(items[i]['n']!),
                                    subtitle: Text(
                                        "Qty: ${cart[i]} | Subtotal: ${double.parse(items[i]['p']!) * cart[i]!} EGP"),
                                    trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                              icon: const Icon(
                                                  Icons.remove_circle,
                                                  color: Colors.red),
                                              onPressed: () => setState(() {
                                                    cart[i]! > 1
                                                        ? cart[i] = cart[i]! - 1
                                                        : cart.remove(i);
                                                    setUI(() {});
                                                  })),
                                          Text("${cart[i]}"),
                                          IconButton(
                                              icon: const Icon(Icons.add_circle,
                                                  color: Colors.green),
                                              onPressed: () => setState(() {
                                                    cart[i] = cart[i]! + 1;
                                                    setUI(() {});
                                                  })),
                                        ]),
                                  ))
                              .toList())),
                  Text("Total Price: $total EGP",
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                      onPressed: cart.isEmpty
                          ? null
                          : () {
                              showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                          title: const Text("تم الطلب ✅"),
                                          content: Text(
                                              "Total: $total EGP\nID: #${Random().nextInt(9000) + 1000}"),
                                          actions: [
                                            TextButton(
                                                onPressed: () {
                                                  setState(() => cart.clear());
                                                  Navigator.pop(ctx);
                                                  Navigator.pop(ctx);
                                                },
                                                child: const Text("موافق"))
                                          ]));
                            },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          minimumSize: const Size(double.infinity, 45)),
                      child: const Text("إتمام الشراء",
                          style: TextStyle(color: Colors.white))),
                ]),
              ),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // تم استخدام الفونت هنا في العنوان الرئيسي
        title: const Text("Sweets Store",
            style: TextStyle(fontFamily: 'Playwrite')),
        actions: [
          Stack(alignment: Alignment.center, children: [
            IconButton(
                icon: const Icon(Icons.shopping_cart), onPressed: showCart),
            if (cart.isNotEmpty)
              Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text("${cart.length}",
                          style: const TextStyle(
                              fontSize: 10, color: Colors.white))))
          ])
        ],
      ),
      drawer: Drawer(
          child: ListView(children: [
        const DrawerHeader(
            decoration: BoxDecoration(color: Colors.pinkAccent),
            // تم استخدام الفونت هنا في عنوان المنيو
            child: Text("Sweets Store Menu",
                style: TextStyle(
                    fontFamily: 'Playwrite',
                    color: Colors.white,
                    fontSize: 24))),
        ListTile(
            leading: const Icon(Icons.wb_sunny),
            title: const Text("الترحيب"),
            onTap: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (ctx) => const SplashPage()))),
        ListTile(
            leading: const Icon(Icons.home),
            title: const Text("الرئيسية"),
            onTap: () => Navigator.pop(context)),
        ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text("السلة"),
            onTap: () {
              Navigator.pop(context);
              showCart();
            }),
        ListTile(
            leading: const Icon(Icons.people),
            title: const Text("الفريق"),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (ctx) => const AboutPage()))),
      ])),
      body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (ctx, i) => Card(
              margin: const EdgeInsets.all(10),
              child: Column(children: [
                Image.asset(items[i]['img']!,
                    height: 150, width: double.infinity, fit: BoxFit.cover),
                ListTile(
                    title: Text(items[i]['n']!),
                    subtitle: Text("${items[i]['p']} EGP"),
                    trailing: ElevatedButton(
                        onPressed: () =>
                            setState(() => cart[i] = (cart[i] ?? 0) + 1),
                        child: const Text("إضافة"))),
              ]))),
    );
  }
}

// 3. صفحة فريق العمل (About Page)
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> team = [
      {"n": "فارس محمد عبد السميع", "id": "231255"},
      {"n": "إسلام احمد محمود", "id": "232084"},
      {"n": "محمد هاني حلمي", "id": "231184"},
      {"n": "محمود أسامة سعد", "id": "231543"},
      {"n": "محمود مهدي سعيد", "id": "232746"},
      {"n": "أحمد محمد فؤاد", "id": "230573"},
      {"n": "محمد عاصم أحمد", "id": "234354"},
      {"n": "محمد ياسر محمد", "id": "233938"},
      {"n": "عبدالرحمن أحمد عبدالله", "id": "231649"}
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("فريق العمل")),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Text("Sweets Store Project",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
        const Divider(height: 30),
        ...team.map((member) => ListTile(
            leading: const Icon(Icons.person),
            title: Text("${member['n']} - ${member['id']}"))),
        const SizedBox(height: 20),
        const Text("تحت إشراف م/ نجلاء",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
      ]),
    );
  }
}
