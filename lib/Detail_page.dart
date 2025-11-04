import 'package:flutter/material.dart';

class Detail_page extends StatelessWidget {
  final String itemTitle;
  const Detail_page({super.key, required this.itemTitle});

  // Fungsi untuk mendapatkan data berdasarkan nama produk
  Map<String, dynamic> getProductData(String title) {
    switch (title) {
      case "Samsung Galaxy S24 Ultra":
        return {
          "image":
              "https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400",
          "description":
              "Flagship Samsung dengan S Pen, kamera 200MP, layar Dynamic AMOLED 2X 6.8 inci, dan prosesor Snapdragon 8 Gen 3.",
          "brand": "Samsung",
          "price": "Rp 29.999.000",
        };
      case "iPhone 15 Pro Max":
        return {
          "image":
              "https://images.unsplash.com/photo-1696446702281-1b0b32d93057?w=400",
          "description":
              "iPhone terbaru dengan chip A17 Pro, kamera 48MP, frame titanium, dan Action Button yang dapat dikustomisasi.",
          "brand": "Apple",
          "price": "Rp 29.999.000",
        };
      case "Xiaomi 14 Ultra":
        return {
          "image":
              "https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=400",
          "description":
              "Flagship Xiaomi dengan kamera Leica, Snapdragon 8 Gen 3, layar 6.73 inci AMOLED, dan fast charging 90W.",
          "brand": "Xiaomi",
          "price": "Rp 19.999.000",
        };
      case "OPPO Find X7 Ultra":
        return {
          "image":
              "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400",
          "description":
              "HP premium OPPO dengan dual periscope telephoto, Snapdragon 8 Gen 3, layar 6.82 inci, dan charging 100W.",
          "brand": "OPPO",
          "price": "Rp 19.999.000",
        };
      case "Google Pixel 8 Pro":
        return {
          "image":
              "https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=400",
          "description":
              "Smartphone Google dengan chip Tensor G3, kamera AI terbaik, layar 6.7 inci LTPO OLED, dan fitur Magic Eraser.",
          "brand": "Google",
          "price": "Rp 19.999.000",
        };
      default:
        return {
          "image": "https://via.placeholder.com/400",
          "description": "Produk tidak ditemukan",
          "brand": "Unknown",
          "price": "Rp 0",
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final productData = getProductData(itemTitle);

    return Scaffold(
      appBar: AppBar(title: Text(itemTitle), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.grey[200],
              child: Image.network(
                productData["image"],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.phone_android,
                      size: 100,
                      color: Colors.grey[400],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Produk
                  Text(
                    itemTitle,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  // Brand
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: Text(
                      productData["brand"],
                      style: TextStyle(
                        color: Colors.blue[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Harga
                  Text(
                    productData["price"],
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                  SizedBox(height: 24),

                  // Divider
                  Divider(thickness: 1),
                  SizedBox(height: 16),

                  // Label Deskripsi
                  Text(
                    "Deskripsi Produk",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),

                  // Deskripsi
                  Text(
                    productData["description"],
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
