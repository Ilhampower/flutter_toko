import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.grey[100],
                child: Stack(
                  children: [
                    Center(child: _buildHeaderImage()),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.3),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.favorite_border, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.share, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // GAMBAR BESAR
                    Center(
                      child: Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _buildMainImage(),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product['name'] ?? 'Product Name',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.amber),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              SizedBox(width: 4),
                              Text(
                                product['rating']?.toString() ?? '4.5',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.amber[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Text(
                      product['price'] ?? 'Rp 0',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),

                    SizedBox(height: 16),

                    Text(
                      'Deskripsi Produk',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      product['description'] ?? 'Deskripsi produk tidak tersedia',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 24),

                    _buildSpecifications(),

                    SizedBox(height: 24),

                    _buildReviewsSection(),

                    SizedBox(height: 100),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),

      bottomSheet: _buildBottomButtons(context),
    );
  }

  // ============================================
  // GAMBAR DETAIL (HEADER)
  // ============================================
  Widget _buildHeaderImage() {
    return _buildImageHandler(size: BoxFit.cover);
  }

  // ============================================
  // GAMBAR UTAMA BESAR
  // ============================================
  Widget _buildMainImage() {
    return _buildImageHandler(size: BoxFit.contain);
  }

  // ============================================
  // HANDLER GAMBAR GLOBAL
  // ============================================
  Widget _buildImageHandler({BoxFit size = BoxFit.cover}) {
    final rawImg = product['image']?.toString() ?? '';

    if (rawImg.isEmpty) {
      return Center(child: Text("📦", style: TextStyle(fontSize: 120)));
    }

    final path = rawImg.startsWith("assets/")
        ? rawImg
        : "assets/images/$rawImg";

    return Image.asset(
      path,
      fit: size,
      errorBuilder: (c, e, s) =>
          Center(child: Text("📦", style: TextStyle(fontSize: 120))),
    );
  }

  // ============================================

  Widget _buildSpecifications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Spesifikasi',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 12),
        ..._getSpecifications().map((spec) => Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      spec,
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  List<String> _getSpecifications() {
    if (product['name'].toString().toLowerCase().contains('iphone')) {
      return [
        'Chip A17 Pro',
        'Layar Super Retina XDR 6.1 inci',
        'Kamera 48MP',
        'Baterai awet',
        'iOS terbaru',
      ];
    } else {
      return [
        'Kualitas premium',
        'Garansi resmi 1 tahun',
        'Support 24/7',
        'Gratis ongkir',
      ];
    }
  }

  // ============================================

  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Ulasan & Rating',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            Spacer(),
            TextButton(
              onPressed: () {},
              child: Text('Lihat Semua', style: TextStyle(color: Colors.blue)),
            ),
          ],
        ),
        SizedBox(height: 12),

        // RATING BOX
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  Text(
                    product['rating']?.toString() ?? '4.5',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber[700],
                    ),
                  ),
                  Row(
                    children: List.generate(
                      5,
                      (i) => Icon(
                        Icons.star,
                        color: i < 4 ? Colors.amber : Colors.grey[300],
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    _buildRatingBar(5, 85),
                    _buildRatingBar(4, 10),
                    _buildRatingBar(3, 3),
                    _buildRatingBar(2, 2),
                    _buildRatingBar(1, 0),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16),

        _buildReviewItem('Ahmad', 'Barangnya mantap, pengiriman cepat!', 5),
        _buildReviewItem('Sari', 'Lumayan, worth it.', 4),
      ],
    );
  }

  Widget _buildRatingBar(int stars, int percentage) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text('$stars'),
          Icon(Icons.star, size: 14, color: Colors.amber),
          SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey[300],
              color: Colors.amber,
            ),
          ),
          SizedBox(width: 8),
          Text('$percentage%'),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String name, String review, int rating) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.blue[100],
                child: Text(name[0], style: TextStyle(color: Colors.blue[800])),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.grey[800])),
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(Icons.star,
                            size: 14,
                            color: i < rating ? Colors.amber : Colors.grey[300]),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: 8),
          Text(review, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  // ============================================
  //  BOTTOM BUTTONS
  // ============================================

  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.remove), onPressed: () {}),
                Container(width: 40, child: Center(child: Text('1'))),
                IconButton(icon: Icon(Icons.add), onPressed: () {}),
              ],
            ),
          ),

          SizedBox(width: 12),

          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Tambah Keranjang',
                  style: TextStyle(color: Colors.blue)),
            ),
          ),

          SizedBox(width: 12),

          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Beli Sekarang',
                  style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }
}
