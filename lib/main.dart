import 'package:flutter/material.dart';
// Tambahkan import ini jika menggunakan rating bar (pastikan paket flutter_rating_bar ditambahkan ke pubspec.yaml)
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Belajar GridView, Card & ListTile'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.grid_view), text: 'GridView'),
            Tab(icon: Icon(Icons.card_giftcard), text: 'Card'),
            Tab(icon: Icon(Icons.list), text: 'ListTile'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          GridViewExample(),
          CardExample(), // Sekarang menampilkan komentar produk
          ListTileExample(),
        ],
      ),
    );
  }
}

// ============================================
// CONTOH 1: GRIDVIEW (Diedit: Satu kolom, dengan background gambar)
// ============================================
class GridViewExample extends StatelessWidget {
  const GridViewExample({super.key});

  final List<String> items = const [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
    'Item 6',
    'Item 7',
    'Item 8',
    'Item 9',
    'Item 10',
    'Item 11',
    'Item 12',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      // Background gambar untuk seluruh GridView
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://picsum.photos/800/600?random=1'), // Gambar placeholder; ganti dengan URL atau asset Anda
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1, // Tetap satu kolom (satu "row" vertikal per item)
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, size: 40, color: Colors.blue[700]),
                    const SizedBox(height: 8),
                    Text(
                      items[index],
                      style: const TextStyle(
                        fontSize: 16,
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
    );
  }
}

// ============================================
// CONTOH 2: CARD (Diedit: Menjadi komentar produk dengan rating)
// ============================================
class CardExample extends StatelessWidget {
  const CardExample({super.key});

  // Data komentar produk dengan rating
  final List<Map<String, dynamic>> comments = const [
    {
      'user': 'Ahmad Rizki',
      'comment': 'Produk ini sangat bagus, kualitasnya tinggi!',
      'rating': 5.0,
    },
    {
      'user': 'Siti Nurhaliza',
      'comment': 'Lumayan, tapi pengirimannya lama.',
      'rating': 3.0,
    },
    {
      'user': 'Budi Santoso',
      'comment': 'Rekomendasi! Harganya worth it.',
      'rating': 4.5,
    },
    {
      'user': 'Dewi Lestari',
      'comment': 'Tidak sesuai ekspektasi, kurang fitur.',
      'rating': 2.0,
    },
    {
      'user': 'Eko Prasetyo',
      'comment': 'Sangat puas, akan beli lagi.',
      'rating': 5.0,
    },
    {
      'user': 'Fitri Handayani',
      'comment': 'Biasa saja, tidak ada yang spesial.',
      'rating': 3.5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: comments.length,
      itemBuilder: (context, index) {
        final comment = comments[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Komentar dari: ${comment['user']}'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama pengguna
                  Text(
                    comment['user'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Komentar
                  Text(
                    comment['comment'] as String,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  // Rating bintang (gunakan flutter_rating_bar jika tersedia)
                  // Jika tidak, ganti dengan widget sederhana seperti Row of Icons
                  Row(
                    children: List.generate(5, (starIndex) {
                      return Icon(
                        starIndex < (comment['rating'] as double).floor()
                            ? Icons.star
                            : Icons.star_border,
                        color: Colors.amber,
                        size: 20,
                      );
                    }),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rating: ${comment['rating']}',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ============================================
// CONTOH 3: LISTTILE (Tidak diubah)
// ============================================
class ListTileExample extends StatelessWidget {
  const ListTileExample({super.key});

  final List<Map<String, dynamic>> contacts = const [
    {
      'name': 'Ahmad Rizki',
      'phone': '081234567890',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Siti Nurhaliza',
      'phone': '081234567891',
      'avatar': Icons.person,
      'status': 'Offline',
    },
    {
      'name': 'Budi Santoso',
      'phone': '081234567892',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Dewi Lestari',
      'phone': '081234567893',
      'avatar': Icons.person,
      'status': 'Away',
    },
    {
      'name': 'Eko Prasetyo',
      'phone': '081234567894',
      'avatar': Icons.person,
      'status': 'Online',
    },
    {
      'name': 'Fitri Handayani',
      'phone': '081234567895',
      'avatar': Icons.person,
      'status': 'Offline',
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'Online':
        return Colors.green;
      case 'Offline':
        return Colors.grey;
      case 'Away':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        final contact = contacts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(
                contact['avatar'] as IconData,
                color: Colors.blue[700],
              ),
            ),
            title: Text(
              contact['name'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(contact['phone'] as String),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: getStatusColor(contact['status'] as String),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      contact['status'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: getStatusColor(contact['status'] as String),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.phone),
              color: Colors.blue,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Memanggil ${contact['name']}...'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(contact['name'] as String),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nomor: ${contact['phone']}'),
                      const SizedBox(height: 8),
                      Text('Status: ${contact['status']}'),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}