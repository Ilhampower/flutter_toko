import '../models/product.dart';

class DummyProducts {
  // Electronics Products
  static final List<Product> electronics = [
    Product(
      id: 'e1',
      name: 'iPhone 15 Pro',
      description: 'Smartphone flagship dengan chip A17 Pro, layar Super Retina XDR, dan kamera 48MP.',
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
        'Titanium design yang ringan dan kuat',
      ],
      stock: 15,
      isFavorite: true,
    ),
    Product(
      id: 'e2',
      name: 'MacBook Air M2',
      description: 'Laptop tipis dan powerful dengan chip M2, performa tinggi untuk produktivitas.',
      price: 18499000,
      rating: 4.9,
      image: '💻',
      category: 'electronics',
      specifications: [
        'Chip Apple M2 dengan 8-core CPU',
        'Layar Liquid Retina 13.6 inci',
        'Memory 8GB unified memory',
        'Storage SSD 256GB',
        'Battery life hingga 18 jam',
        'Fanless design yang senyap',
      ],
      stock: 8,
      isFavorite: false,
    ),
    Product(
      id: 'e3',
      name: 'AirPods Pro',
      description: 'Wireless earbuds dengan Active Noise Cancellation dan kualitas audio tinggi.',
      price: 3499000,
      rating: 4.7,
      image: '🎧',
      category: 'electronics',
      specifications: [
        'Active Noise Cancellation',
        'Transparency mode',
        'Spatial Audio dengan dynamic head tracking',
        'Baterai hingga 6 jam dengan ANC',
        'Wireless charging case',
        'Sweat and water resistant',
      ],
      stock: 25,
      isFavorite: true,
    ),
    Product(
      id: 'e4',
      name: 'iPad Pro',
      description: 'Tablet profesional dengan chip M2 dan layar Liquid Retina XDR.',
      price: 12999000,
      rating: 4.6,
      image: '📟',
      category: 'electronics',
      specifications: [
        'Chip M2 dengan 8-core CPU',
        'Layar Liquid Retina XDR 12.9 inci',
        'Kamera 12MP Wide dan 10MP Ultra Wide',
        'Support Apple Pencil (2nd generation)',
        'Thunderbolt / USB 4 port',
        'Face ID untuk autentikasi aman',
      ],
      stock: 12,
      isFavorite: false,
    ),
    Product(
      id: 'e5',
      name: 'Apple Watch Series 9',
      description: 'Smartwatch dengan fitur kesehatan lengkap dan performa tinggi.',
      price: 5999000,
      rating: 4.5,
      image: '⌚',
      category: 'electronics',
      specifications: [
        'Chip S9 SiP dengan 64-bit dual-core',
        'Always-On Retina display',
        'ECG app dan blood oxygen app',
        'Water resistant 50 meters',
        'GPS + Cellular options',
        'Baterai all-day (18 jam)',
      ],
      stock: 20,
      isFavorite: true,
    ),
  ];

  // Fashion Products
  static final List<Product> fashion = [
    Product(
      id: 'f1',
      name: 'Kaos Polos Premium',
      description: 'Kaos cotton combed 30s dengan bahan premium dan jahitan rapi.',
      price: 89000,
      rating: 4.5,
      image: '👕',
      category: 'fashion',
      specifications: [
        'Bahan cotton combed 30s',
        'Jahitan rantai dan overdeck',
        'Lingkar badan relax fit',
        'Tersedia warna hitam, putih, navy',
        'Bahan tidak menerawang',
        'Minimal order 1 pcs',
      ],
      stock: 50,
      isFavorite: false,
    ),
    Product(
      id: 'f2',
      name: 'Celana Jeans Slim Fit',
      description: 'Celana jeans dengan cut slim fit dan bahan denim premium.',
      price: 199000,
      rating: 4.3,
      image: '👖',
      category: 'fashion',
      specifications: [
        'Bahan denim stretch premium',
        'Cut slim fit modern',
        'Five pockets design',
        'Wash stone blue dan dark blue',
        'Size 28-38 available',
        'Import quality fabric',
      ],
      stock: 30,
      isFavorite: true,
    ),
    Product(
      id: 'f3',
      name: 'Sepatu Sneaker Casual',
      description: 'Sneaker casual dengan sole yang nyaman dan design trendy.',
      price: 299000,
      rating: 4.6,
      image: '👟',
      category: 'fashion',
      specifications: [
        'Upper material: synthetic leather',
        'Sole: rubber dengan pattern grip',
        'Insole: memory foam',
        'Style: low top casual',
        'Warna: white, black, navy',
        'Size 39-45 available',
      ],
      stock: 25,
      isFavorite: false,
    ),
    Product(
      id: 'f4',
      name: 'Jaket Hoodie Premium',
      description: 'Jaket hoodie dengan bahan fleece tebal dan design street style.',
      price: 159000,
      rating: 4.4,
      image: '🧥',
      category: 'fashion',
      specifications: [
        'Bahan french terry fleece',
        'Design hood dengan drawstring',
        'Kangaroo pocket depan',
        'Ribbed cuff dan hem',
        'Tersedia oversized fit',
        'Warna earth tone collection',
      ],
      stock: 35,
      isFavorite: true,
    ),
    Product(
      id: 'f5',
      name: 'Topi Baseball Cap',
      description: 'Topi baseball adjustable dengan logo embroidery yang rapi.',
      price: 49000,
      rating: 4.2,
      image: '🧢',
      category: 'fashion',
      specifications: [
        'Material: cotton twill',
        'Adjustable strap belakang',
        'Logo embroidery premium',
        'Curved visor design',
        'One size fits most',
        'Warna: black, navy, olive',
      ],
      stock: 40,
      isFavorite: false,
    ),
  ];

  // Food Products
  static final List<Product> food = [
    Product(
      id: 'fd1',
      name: 'Burger Special',
      description: 'Burger dengan daging sapi premium, sayuran segar, dan sauce spesial.',
      price: 35000,
      rating: 4.4,
      image: '🍔',
      category: 'food',
      specifications: [
        'Daging sapi 100% premium',
        'Bun freshly baked daily',
        'Sayuran segar (lettuce, tomato, onion)',
        'Special sauce homemade',
        'Cheese slice premium',
        'Served with french fries',
      ],
      stock: 100,
      isFavorite: true,
    ),
    Product(
      id: 'fd2',
      name: 'Pizza Margherita',
      description: 'Pizza authentic dengan tomat fresh, mozzarella, dan basil.',
      price: 65000,
      rating: 4.7,
      image: '🍕',
      category: 'food',
      specifications: [
        'Dough handmade daily',
        'San Marzano tomato sauce',
        'Fresh mozzarella cheese',
        'Fresh basil leaves',
        'Extra virgin olive oil',
        'Diameter 30cm (personal size)',
      ],
      stock: 20,
      isFavorite: false,
    ),
    Product(
      id: 'fd3',
      name: 'Sushi Platter',
      description: 'Berbagai jenis sushi dengan ikan segar dan nasi premium.',
      price: 120000,
      rating: 4.8,
      image: '🍣',
      category: 'food',
      specifications: [
        'Salmon, tuna, dan ebi sushi',
        'Nasi jepang premium',
        'Wasabi dan pickled ginger',
        'Soy sauce packet included',
        'Freshly prepared daily',
        'Untuk 2-3 orang',
      ],
      stock: 15,
      isFavorite: true,
    ),
    Product(
      id: 'fd4',
      name: 'Fried Chicken Box',
      description: 'Ayam goreng crispy dengan bumbu rahasia dan sambal spesial.',
      price: 25000,
      rating: 4.3,
      image: '🍗',
      category: 'food',
      specifications: [
        'Ayam pilihan fresh',
        'Bumbu marinasi 24 jam',
        'Crispy coating spesial',
        'Sambal homemade',
        'Nasi putih hangat',
        'Pickles dan coleslaw',
      ],
      stock: 50,
      isFavorite: false,
    ),
    Product(
      id: 'fd5',
      name: 'Ice Cream Sundae',
      description: 'Ice cream vanilla premium dengan topping coklat dan kacang.',
      price: 18000,
      rating: 4.6,
      image: '🍦',
      category: 'food',
      specifications: [
        'Vanilla bean ice cream',
        'Chocolate fudge sauce',
        'Crushed peanuts',
        'Whipped cream',
        'Cherry on top',
        'Served in glass bowl',
      ],
      stock: 30,
      isFavorite: true,
    ),
  ];

  // Games Products
  static final List<Product> games = [
    Product(
      id: 'g1',
      name: 'PS5 DualSense Controller',
      description: 'Wireless controller untuk PS5 dengan haptic feedback dan adaptive triggers.',
      price: 899000,
      rating: 4.7,
      image: '🎮',
      category: 'games',
      specifications: [
        'Haptic feedback',
        'Adaptive triggers',
        'Built-in microphone',
        'Create button',
        '3.5mm headphone jack',
        'USB Type-C charging',
      ],
      stock: 12,
      isFavorite: false,
    ),
    Product(
      id: 'g2',
      name: 'Nintendo Switch OLED',
      description: 'Hybrid gaming console dengan layar OLED 7 inci dan design premium.',
      price: 4999000,
      rating: 4.8,
      image: '🕹️',
      category: 'games',
      specifications: [
        'Layar OLED 7 inci',
        'Storage 64GB internal',
        'Dock dengan LAN port',
        'Joy-Con controllers',
        'Baterai life 4.5-9 jam',
        'Hybrid console (TV/Handheld)',
      ],
      stock: 5,
      isFavorite: true,
    ),
    Product(
      id: 'g3',
      name: 'Gaming Mouse RGB',
      description: 'High precision gaming mouse dengan RGB lighting dan programmable buttons.',
      price: 299000,
      rating: 4.5,
      image: '🖱️',
      category: 'games',
      specifications: [
        'Sensor optical 16000 DPI',
        '6 programmable buttons',
        'RGB lighting effects',
        'Polling rate 1000Hz',
        'Braided cable 2m',
        'Ergonomic design',
      ],
      stock: 18,
      isFavorite: false,
    ),
    Product(
      id: 'g4',
      name: 'Mechanical Keyboard',
      description: 'Mechanical keyboard dengan blue switches dan RGB backlit.',
      price: 499000,
      rating: 4.6,
      image: '⌨️',
      category: 'games',
      specifications: [
        'Blue mechanical switches',
        'RGB backlit customizable',
        'Anti-ghosting N-key rollover',
        'Aluminum alloy frame',
        'Detachable USB-C cable',
        'Wrist rest included',
      ],
      stock: 10,
      isFavorite: true,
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

  // Get featured products (high rating)
  static List<Product> get featuredProducts {
    return allProducts.where((product) => product.rating >= 4.5).toList();
  }

  // Get favorite products
  static List<Product> get favoriteProducts {
    return allProducts.where((product) => product.isFavorite).toList();
  }

  // Get products by search query
  static List<Product> searchProducts(String query) {
    if (query.isEmpty) return allProducts;
    
    return allProducts.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase()) ||
             product.description.toLowerCase().contains(query.toLowerCase()) ||
             product.category.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Get categories list
  static List<String> get categories {
    return ['electronics', 'fashion', 'food', 'games'];
  }

  // Get category name
  static String getCategoryName(String category) {
    switch (category) {
      case 'electronics':
        return 'Elektronik';
      case 'fashion':
        return 'Fashion';
      case 'food':
        return 'Makanan';
      case 'games':
        return 'Game';
      default:
        return category;
    }
  }

  // Get category color
  static int getCategoryColor(String category) {
    switch (category) {
      case 'electronics':
        return 0xFF2196F3; // Blue
      case 'fashion':
        return 0xFFE91E63; // Pink
      case 'food':
        return 0xFFFF9800; // Orange
      case 'games':
        return 0xFF4CAF50; // Green
      default:
        return 0xFF2196F3; // Blue default
    }
  }
}