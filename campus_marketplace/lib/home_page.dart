import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/item.dart';
import 'models/favorites_model.dart';
import 'widgets/item_list_section.dart';
import 'favorites_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. สร้างตัวแปรเก็บคำค้นหา (Ephemeral State)
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // 2. กรองรายการสินค้า (catalog) โดยเทียบชื่อสินค้ากับคำค้นหา
    final filteredCatalog = catalog.where((item) {
      return item.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Marketplace'),
        actions: [
          IconButton(
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite),
                Text(' ${context.watch<FavoritesModel>().itemCount}'),
              ],
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 3. สร้าง TextField สำหรับพิมพ์ค้นหา
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'ค้นหาสินค้า',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                // อัปเดตหน้าจอทันทีเมื่อพิมพ์
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          
          // 4. ส่งรายการสินค้าที่กรองแล้วไปแสดง
          Expanded(
            child: ItemListSection(catalog: filteredCatalog),
          ),
        ],
      ),
    );
  }
}