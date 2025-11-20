import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String? selectedCategory;

  ProductListScreen({this.selectedCategory});

  // Dummy data produk berdasarkan kategori
  final Map<String, List<Map<String, dynamic>>> categoryProducts = {
    'electronics': [
      {
        'name': 'iPhone 15 Pro',
        'price': 'Rp 15.999.000',
        'image': '📱',
        'rating': 4.8,
        'description': 'Smartphone flagship dengan chip A17 Pro',
      },
      {
        'name': 'MacBook Air M2',
        'price': 'Rp 18.499.000',
        'image': '💻',
        'rating': 4.9,
        'description': 'Laptop tipis dan powerful dengan chip M2',
      },
      {
        'name': 'AirPods Pro',
        'price': 'Rp 3.499.000',
        'image': '🎧',
        'rating': 4.7,
        'description': 'Wireless earbuds dengan noise cancellation',
      },
      {
        'name': 'iPad Pro',
        'price': 'Rp 12.999.000',
        'image': '📟',
        'rating': 4.6,
        'description': 'Tablet profesional dengan layar Liquid Retina',
      },
      {
        'name': 'Apple Watch',
        'price': 'Rp 5.999.000',
        'image': '⌚',
        'rating': 4.5,
        'description': 'Smartwatch dengan fitur kesehatan lengkap',
      },
    ],
    'fashion': [
      {
        'name': 'Kaos Polos Premium',
        'price': 'Rp 89.000',
        'image': '👕',
        'rating': 4.5,
        'description': 'Kaos cotton combed 30s premium quality',
      },
      {
        'name': 'Celana Jeans Slim',
        'price': 'Rp 199.000',
        'image': '👖',
        'rating': 4.3,
        'description': 'Celana jeans slim fit dengan bahan denim premium',
      },
      {
        'name': 'Sepatu Sneaker',
        'price': 'Rp 299.000',
        'image': '👟',
        'rating': 4.6,
        'description': 'Sneaker casual dengan sole yang nyaman',
      },
      {
        'name': 'Jaket Hoodie',
        'price': 'Rp 159.000',
        'image': '🧥',
        'rating': 4.4,
        'description': 'Jaket hoodie dengan bahan fleece tebal',
      },
      {
        'name': 'Topi Baseball',
        'price': 'Rp 49.000',
        'image': '🧢',
        'rating': 4.2,
        'description': 'Topi baseball adjustable dengan logo embroidery',
      },
    ],
    'food': [
      {
        'name': 'Burger Special',
        'price': 'Rp 35.000',
        'image': '🍔',
        'rating': 4.4,
        'description': 'Burger dengan daging sapi premium dan sayuran segar',
      },
      {
        'name': 'Pizza Margherita',
        'price': 'Rp 65.000',
        'image': '🍕',
        'rating': 4.7,
        'description': 'Pizza dengan tomat, mozzarella, dan basil fresh',
      },
      {
        'name': 'Sushi Platter',
        'price': 'Rp 120.000',
        'image': '🍣',
        'rating': 4.8,
        'description': 'Berbagai jenis sushi dengan ikan segar',
      },
      {
        'name': 'Fried Chicken',
        'price': 'Rp 25.000',
        'image': '🍗',
        'rating': 4.3,
        'description': 'Ayam goreng crispy dengan bumbu rahasia',
      },
      {
        'name': 'Ice Cream Sundae',
        'price': 'Rp 18.000',
        'image': '🍦',
        'rating': 4.6,
        'description': 'Ice cream vanilla dengan topping coklat dan kacang',
      },
    ],
    'games': [
      {
        'name': 'PS5 Controller',
        'price': 'Rp 899.000',
        'image': '🎮',
        'rating': 4.7,
        'description': 'DualSense wireless controller for PS5',
      },
      {
        'name': 'Nintendo Switch',
        'price': 'Rp 4.999.000',
        'image': '🕹️',
        'rating': 4.8,
        'description': 'Hybrid gaming console dari Nintendo',
      },
      {
        'name': 'Gaming Mouse',
        'price': 'Rp 299.000',
        'image': '🖱️',
        'rating': 4.5,
        'description': 'High precision gaming mouse dengan RGB',
      },
      {
        'name': 'Mechanical Keyboard',
        'price': 'Rp 499.000',
        'image': '⌨️',
        'rating': 4.6,
        'description': 'Mechanical keyboard dengan switch blue',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> products = 
        categoryProducts[selectedCategory ?? 'electronics'] ?? [];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          "Produk ${_getCategoryName(selectedCategory ?? 'electronics')}",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: _getCategoryColor(selectedCategory),
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Header dengan info kategori
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _getCategoryColor(selectedCategory)?.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Text(
                  '${products.length} produk ditemukan',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Kategori ${_getCategoryName(selectedCategory ?? 'electronics')}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          
          // List produk
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return _buildProductCard(product, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product, BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            // Product Icon/Image
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: _getCategoryColor(selectedCategory)?.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getCategoryColor(selectedCategory)!.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  product['image'],
                  style: TextStyle(fontSize: 28),
                ),
              ),
            ),
            
            SizedBox(width: 16),
            
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    product['description'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text(
                        product['rating'].toString(),
                        style: TextStyle(
                          fontSize: 12, 
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Text(
                        product['price'],
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            SizedBox(width: 12),
            
            // ⭐⭐ TOMBOL DETAIL YANG SUDAH DIPERBAIKI ⭐⭐
            Container(
              height: 40,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailScreen(product: product),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getCategoryColor(selectedCategory),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                ),
                child: Text(
                  'DETAIL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryName(String category) {
    switch (category) {
      case 'electronics': return 'Elektronik';
      case 'fashion': return 'Fashion';
      case 'food': return 'Makanan';
      case 'games': return 'Game';
      default: return category;
    }
  }

  Color? _getCategoryColor(String? category) {
    switch (category) {
      case 'electronics': return Colors.blue;
      case 'fashion': return Colors.pink;
      case 'food': return Colors.orange;
      case 'games': return Colors.green;
      default: return Colors.blue;
    }
  }
}