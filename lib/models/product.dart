class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String image;
  final String category;
  final List<String> specifications;
  final bool isFavorite;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
    required this.category,
    this.specifications = const [],
    this.isFavorite = false,
    this.stock = 0,
  });

  // Convert Product to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'image': image,
      'category': category,
      'specifications': specifications,
      'isFavorite': isFavorite,
      'stock': stock,
    };
  }

  // Create Product from Map
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: map['price']?.toDouble() ?? 0.0,
      rating: map['rating']?.toDouble() ?? 0.0,
      image: map['image'] ?? '',
      category: map['category'] ?? '',
      specifications: List<String>.from(map['specifications'] ?? []),
      isFavorite: map['isFavorite'] ?? false,
      stock: map['stock'] ?? 0,
    );
  }

  // Copy with method untuk update data
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? rating,
    String? image,
    String? category,
    List<String>? specifications,
    bool? isFavorite,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      image: image ?? this.image,
      category: category ?? this.category,
      specifications: specifications ?? this.specifications,
      isFavorite: isFavorite ?? this.isFavorite,
      stock: stock ?? this.stock,
    );
  }

  // Get formatted price
  String get formattedPrice {
    return 'Rp ${price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        )}';
  }

  // Check if product is available
  bool get isAvailable => stock > 0;

  // Get discount price (optional)
  double get discountPrice {
    return price * 0.9; // 10% discount contoh
  }

  // Get formatted discount price
  String get formattedDiscountPrice {
    return 'Rp ${discountPrice.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        )}';
  }

  // Check if product has discount
  bool get hasDiscount => true; // Atau logika discount sesuai kebutuhan

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, category: $category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode {
    return id.hashCode;
  }
}

// Sample product data
class DummyProducts {
  static List<Product> get electronics => [
        Product(
          id: '1',
          name: 'iPhone 15 Pro',
          description: 'Smartphone flagship dengan chip A17 Pro',
          price: 15999000,
          rating: 4.8,
          image: '📱',
          category: 'electronics',
          specifications: [
            'Chip A17 Pro dengan Neural Engine',
            'Layar Super Retina XDR 6.1 inci',
            'Kamera 48MP dengan quad-pixel sensor',
            'Baterai all-day dengan fast charging',
            'iOS 17 dengan fitur keamanan terbaru',
          ],
          stock: 15,
        ),
        Product(
          id: '2',
          name: 'MacBook Air M2',
          description: 'Laptop tipis dan powerful dengan chip M2',
          price: 18499000,
          rating: 4.9,
          image: '💻',
          category: 'electronics',
          specifications: [
            'Chip Apple M2 dengan 8-core CPU',
            'Layar Retina 13.6 inci',
            'Memory 8GB unified memory',
            'Storage SSD 256GB',
            'Battery life hingga 18 jam',
          ],
          stock: 8,
        ),
        Product(
          id: '3',
          name: 'AirPods Pro',
          description: 'Wireless earbuds dengan noise cancellation',
          price: 3499000,
          rating: 4.7,
          image: '🎧',
          category: 'electronics',
          stock: 25,
        ),
      ];

  static List<Product> get fashion => [
        Product(
          id: '4',
          name: 'Kaos Polos Premium',
          description: 'Kaos cotton combed 30s premium quality',
          price: 89000,
          rating: 4.5,
          image: '👕',
          category: 'fashion',
          stock: 50,
        ),
        Product(
          id: '5',
          name: 'Celana Jeans Slim',
          description: 'Celana jeans slim fit dengan bahan denim premium',
          price: 199000,
          rating: 4.3,
          image: '👖',
          category: 'fashion',
          stock: 30,
        ),
      ];

  static List<Product> get food => [
        Product(
          id: '6',
          name: 'Burger Special',
          description: 'Burger dengan daging sapi premium dan sayuran segar',
          price: 35000,
          rating: 4.4,
          image: '🍔',
          category: 'food',
          stock: 100,
        ),
        Product(
          id: '7',
          name: 'Pizza Margherita',
          description: 'Pizza dengan tomat, mozzarella, dan basil fresh',
          price: 65000,
          rating: 4.7,
          image: '🍕',
          category: 'food',
          stock: 20,
        ),
      ];

  static List<Product> get games => [
        Product(
          id: '8',
          name: 'PS5 Controller',
          description: 'DualSense wireless controller for PS5',
          price: 899000,
          rating: 4.7,
          image: '🎮',
          category: 'games',
          stock: 12,
        ),
        Product(
          id: '9',
          name: 'Nintendo Switch',
          description: 'Hybrid gaming console dari Nintendo',
          price: 4999000,
          rating: 4.8,
          image: '🕹️',
          category: 'games',
          stock: 5,
        ),
      ];

  // Get all products
  static List<Product> get allProducts {
    return [
      ...electronics,
      ...fashion,
      ...food,
      ...games,
    ];
  }

  // Get products by category
  static List<Product> getProductsByCategory(String category) {
    switch (category) {
      case 'electronics':
        return electronics;
      case 'fashion':
        return fashion;
      case 'food':
        return food;
      case 'games':
        return games;
      default:
        return allProducts;
    }
  }

  // Find product by ID
  static Product? findById(String id) {
    try {
      return allProducts.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}