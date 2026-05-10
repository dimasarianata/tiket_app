import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Contoh data list
    final List<Map<String, String>> items = [
      {
        'title': 'Flutter',
        'subtitle': 'Framework untuk membuat aplikasi mobile',
      },
      {
        'title': 'Dart',
        'subtitle': 'Bahasa pemrograman Flutter',
      },
      {
        'title': 'Widget',
        'subtitle': 'Komponen dasar UI di Flutter',
      },
      {
        'title': 'ListView',
        'subtitle': 'Widget untuk menampilkan daftar',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('List Page'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(items[index]['title']!),
              subtitle: Text(items[index]['subtitle']!),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Kamu memilih ${items[index]['title']}',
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