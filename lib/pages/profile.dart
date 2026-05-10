import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final nama = TextEditingController();
  final nim = TextEditingController();
  final kelas = TextEditingController();

  bool setuju = false;
  String gender = "Laki-laki";

  void simpanData() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Simpan data profile?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Fluttertoast.showToast(msg: "Data berhasil disimpan");
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  Widget inputField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/profile.jpg"),
            ),

            const SizedBox(height: 20),

            inputField("Nama", nama),
            const SizedBox(height: 10),
            inputField("NIM", nim),
            const SizedBox(height: 10),
            inputField("Kelas", kelas),

            const SizedBox(height: 10),

            // RADIO
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Jenis Kelamin"),
            ),

            RadioListTile(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: gender,
              onChanged: (val) {
                setState(() => gender = val!);
              },
            ),
            RadioListTile(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: gender,
              onChanged: (val) {
                setState(() => gender = val!);
              },
            ),

            // CHECKBOX
            CheckboxListTile(
              title: const Text("Saya setuju dengan data di atas"),
              value: setuju,
              onChanged: (val) {
                setState(() => setuju = val!);
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: setuju ? simpanData : null,
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}