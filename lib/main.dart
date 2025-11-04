import 'package:flutter/material.dart';
import 'package:pertemuan4/Detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "navigator flutter",
      home: Homepage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> products = [
      "Samsung Galaxy S24 Ultra",
      "iPhone 15 Pro Max",
      "Xiaomi 14 Ultra",
      "OPPO Find X7 Ultra",
      "Google Pixel 8 Pro",
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('daftar product'),
        backgroundColor: Colors.red,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Detail_page(itemTitle: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
