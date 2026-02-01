import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AllBooksPage extends StatelessWidget {
  final String query;

  const AllBooksPage({super.key, required this.query});

  Future<List<dynamic>> getAllBooks() async {
    final response = await http.get(
      Uri.parse('https://openlibrary.org/search.json?q=$query&limit=30'),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json['docs'];
    } else {
      throw Exception('Gagal memuat semua buku');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[800],
      appBar: AppBar(title: const Text('Semua Buku')),
      body: FutureBuilder<List<dynamic>>(
        future: getAllBooks(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final book = data[index];
                final coverId = book['cover_i'];

                return Card(
                  elevation: 5,
                  child: ListTile(
                    leading: coverId != null
                        ? Image.network(
                            'https://covers.openlibrary.org/b/id/$coverId-S.jpg',
                          )
                        : const Icon(Icons.book),
                    title: Text(book['title'] ?? 'Tanpa Judul'),
                    subtitle: Text(book['author_name']?.join(', ') ?? ''),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
