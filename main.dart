import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantApp());
}

class RestaurantApp extends StatelessWidget {
  const RestaurantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Detail Restoran',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF18A77A),
          primary: const Color(0xFF18A77A),
        ),
      ),
      home: const RestaurantDetailPage(),
    );
  }
}

class RestaurantDetailPage extends StatelessWidget {
  const RestaurantDetailPage({super.key});

  // Data Restoran
  final String restaurantName = 'La Brasserie Bistro';
  final String restaurantImage =
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1000&q=80';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),

      // ============================================================
      // SPESIFIKASI 1: AppBar dengan judul nama restoran & tombol share (IconButton)
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF18A77A),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Tombol Kembali diklik')),
            );
          },
        ),
        title: Text(
          restaurantName,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Membagikan informasi restoran...'),
                ),
              );
            },
          ),
        ],
      ),

      // ============================================================
      // SPESIFIKASI 7: FloatingActionButton untuk reservasi
      // ============================================================
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: SizedBox(
        width: 220,
        height: 48,
        child: FloatingActionButton.extended(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Reservasi Berhasil Dimulai!')),
            );
          },
          backgroundColor: const Color(0xFF18A77A),
          foregroundColor: Colors.white,
          elevation: 4,
          icon: const Icon(Icons.calendar_today_rounded, size: 20),
          label: const Text(
            'Reservasi Sekarang',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============================================================
            // SPESIFIKASI 2: Gambar restoran fullwidth di bagian atas (Image.network dengan BoxFit.cover)
            // ============================================================
            SizedBox(
              width: double.infinity,
              height: 220,
              child: Image.network(
                restaurantImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFFE2E8F0),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.restaurant,
                            size: 50,
                            color: Color(0xFF718096),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'La Brasserie Bistro',
                            style: TextStyle(
                              color: Color(0xFF718096),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // ============================================================
            // SPESIFIKASI 3: Container info utama: nama restoran, rating (Icon star + Text), kategori, dan alamat
            // ============================================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAMA RESTORAN
                  Text(
                    restaurantName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),

                  // SPESIFIKASI 8: SizedBox & Padding untuk spacing yang rapi
                  const SizedBox(height: 8),

                  // RATING & KATEGORI
                  Row(
                    children: [
                      // Icon Star + Text Rating
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF9E6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Color(0xFFFFB800),
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '4.8',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 6),

                      const Text(
                        '(1.250 Ulasan)',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),

                      const SizedBox(width: 12),

                      // Kategori
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F4EA),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.restaurant_menu,
                              size: 14,
                              color: Color(0xFF18A77A),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Western • Bistro',
                              style: TextStyle(
                                color: Color(0xFF18A77A),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // ALAMAT RESTORAN
                  const Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.grey, size: 16),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'Jl. Kemang Raya No.45, Jakarta Selatan',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // SPESIFIKASI 4: Row untuk 3 statistik: Jarak (km), Waktu buka, Harga rata-rata pakai Column di dalam Row
                  // ============================================================
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Column 1: Jarak
                        const Expanded(
                          child: Column(
                            children: [
                              Icon(
                                Icons.near_me,
                                color: Color(0xFF18A77A),
                                size: 20,
                              ),
                              SizedBox(height: 4),
                              Text(
                                '2.5 km',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Jarak',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: 30,
                          width: 1,
                          color: Colors.grey.shade300,
                        ),

                        // Column 2: Waktu Buka
                        const Expanded(
                          child: Column(
                            children: [
                              Icon(
                                Icons.access_time,
                                color: Color(0xFF18A77A),
                                size: 20,
                              ),
                              SizedBox(height: 4),
                              Text(
                                '10.00 - 22.00',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Waktu Buka',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          height: 30,
                          width: 1,
                          color: Colors.grey.shade300,
                        ),

                        // Column 3: Harga Rata-rata
                        const Expanded(
                          child: Column(
                            children: [
                              Icon(
                                Icons.payments_outlined,
                                color: Color(0xFF18A77A),
                                size: 20,
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Rp 100.000',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Harga Rata-rata',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ============================================================
                  // SPESIFIKASI 5: Deskripsi restoran dalam Text dengan maxLines dan overflow
                  // ============================================================
                  const Text(
                    'Tentang Restoran',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'La Brasserie Bistro menghadirkan pengalaman bersantap dengan cita rasa khas Eropa '
                    'dalam suasana yang hangat dan elegan. Menggunakan bahan-bahan segar pilihan '
                    'dan racikan chef berpengalaman untuk setiap hidangan istimewa.',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Color(0xFF4A5568),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () {},
                    child: const Text(
                      'Selengkapnya ›',
                      style: TextStyle(
                        color: Color(0xFF18A77A),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ============================================================
            // SPESIFIKASI 6: Section 'Menu Populer' dengan minimal 3 Card menu (Stack: gambar + nama + harga)
            // ============================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Menu Populer',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Lihat Semua ›',
                          style: TextStyle(
                            color: Color(0xFF18A77A),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Minimal 3 Card Menu
                  const Row(
                    children: [
                      Expanded(
                        child: MenuCardItem(
                          imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=500&q=80',
                          title: 'Grilled Sirloin Steak',
                          price: 'Rp 145.000',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: MenuCardItem(
                          imageUrl: 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?auto=format&fit=crop&w=500&q=80',
                          title: 'Truffle Carbonara',
                          price: 'Rp 98.000',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: MenuCardItem(
                          imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?auto=format&fit=crop&w=500&q=80',
                          title: 'Grilled Salmon',
                          price: 'Rp 128.000',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Spacing bawah agar FloatingActionButton tidak menutupi menu
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// WIDGET CARD MENU MENGGUNAKAN STACK (Gambar + Nama + Harga)
// ============================================================
class MenuCardItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;

  const MenuCardItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Inner layout: Gambar & detail
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar makanan (BoxFit.cover)
              SizedBox(
                height: 100,
                width: double.infinity,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFEDF2F7),
                      child: const Center(
                        child: Icon(Icons.fastfood, color: Color(0xFFA0AEC0)),
                      ),
                    );
                  },
                ),
              ),

              // Info Nama & Harga
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF18A77A),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Positioned badge di dalam Stack
          Positioned(
            top: 6,
            right: 6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
              ),
              child: const Icon(
                Icons.favorite_border,
                size: 14,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
