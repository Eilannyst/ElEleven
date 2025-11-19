import 'package:eleleven/screens/myproduct_list.dart';
import 'package:eleleven/screens/product_entry_list.dart';
import 'package:flutter/material.dart';
import 'package:eleleven/widgets/left_drawer.dart';
import 'package:eleleven/screens/productlist_form.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final String nama = "Elizabeth Meilanny S";
  final String npm = "2406433522";
  final String kelas = "B";

  final List<ItemHomepage> items = [
    ItemHomepage("Semua Produk", Icons.store),
    ItemHomepage("Produk Saya", Icons.person),
    ItemHomepage("Tambah Produk", Icons.add_box),
    ItemHomepage("Logout", Icons.logout),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ElEleven Football Shop',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      drawer: const LeftDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InfoCard(title: 'NPM', content: npm),
                InfoCard(title: 'Nama', content: nama),
                InfoCard(title: 'Kelas', content: kelas),
              ],
            ),

            const SizedBox(height: 16.0),
            const Text(
              'Selamat datang di ElEleven Football Shop!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: items.map((item) {
                  return ItemCard(item);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemHomepage {
  final String name;
  final IconData icon;

  ItemHomepage(this.name, this.icon);
}

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF8E8EE),   // 🎀 PASTEL PINK
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () {
          if (item.name == "Semua Produk") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductEntryListPage()),
            );
          } else if (item.name == "Produk Saya") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MyproductList()),
            );
          } else if (item.name == "Tambah Produk") {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductFormPage()),
            );
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.black87, size: 32),
                const SizedBox(height: 8),
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  final String title;
  final String content;

  const InfoCard({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      child: Container(
        width: MediaQuery.of(context).size.width / 3.5,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(content),
          ],
        ),
      ),
    );
  }
}
