import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> data = List.generate(
      7,
      (index) => "Pertemuan ${index + 1}",
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("List Pertemuan"),
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: const Icon(Icons.book),
              title: Text(data[index]),
              trailing: const Icon(Icons.arrow_forward_ios),

              // 👉 INTERAKSI (sesuai materi UI + button)
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Detail Pertemuan"),
                    content: Text("${data[index]} dipilih"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      )
                    ],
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