import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toko Buku Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> books = [
    {
      'title': 'Pemrograman Flutter untuk Pemula',
      'image': 'assets/flutter_book.jpg',
      'description': 'Buku ini membahas dasar-dasar Flutter dari instalasi hingga pembuatan aplikasi sederhana.'
    },
    {
      'title': 'Algoritma dan Struktur Data',
      'image': 'assets/algoritma_book.jpg',
      'description': 'Panduan komprehensif untuk memahami konsep algoritma dan struktur data secara praktis.'
    },
    {
      'title': 'Kecerdasan Buatan Modern',
      'image': 'assets/ai_book.jpg',
      'description': 'Membahas konsep, metode, dan aplikasi kecerdasan buatan dalam dunia nyata.'
    },
    {
      'title': 'Jaringan Komputer dan Keamanan Informasi',
      'image': 'assets/network_book.jpg',
      'description': 'Pelajari dasar jaringan komputer serta teknik menjaga keamanan informasi di era digital.'
    },
    {
      'title': 'Dasar Pemrograman Python',
      'image': 'assets/python_book.jpg',
      'description': 'Buku pengantar Python dengan contoh kasus menarik untuk pembelajaran interaktif.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Buku'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            elevation: 4,
            child: ListTile(
              leading: Image.asset(
                book['image']!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(book['title']!),
              subtitle: Text('Lihat detail...'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      title: book['title']!,
                      image: book['image']!,
                      description: book['description']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
