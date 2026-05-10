import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'detail_page.dart';
import 'list_page.dart';
import 'profile.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeTravelPage(),
    const ListPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: pages[currentIndex],
      ),
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: currentIndex,
        onTap: (i) {
          setState(() {
            currentIndex = i;
          });
        },
        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text("Home"),
            selectedColor: Colors.blue,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.list),
            title: const Text("Materi"),
            selectedColor: Colors.orange,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.green,
          ),
          ],
      ),
    );
  }
}

class HomeTravelPage extends StatelessWidget {
  const HomeTravelPage({super.key});

  Widget menuItem(
    BuildContext context,
    IconData icon,
    String title,
    String desc,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              title: title,
              description: desc,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.blue, size: 32),
          ),
          const SizedBox(height: 8),
          Text(title),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF00A1E4),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "TicketGo",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Pesan tiket jadi lebih mudah",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
              ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 18,
                children: [
                  menuItem(
                    context,
                    Icons.flight,
                    "Pesawat",
                    "Pemesanan tiket pesawat domestik dan internasional.",
                  ),
                  menuItem(
                    context,
                    Icons.hotel,
                    "Hotel",
                    "Booking hotel dengan promo terbaik.",
                  ),
                  menuItem(
                    context,
                    Icons.train,
                    "Kereta",
                    "Pesan tiket kereta cepat dan mudah.",
                  ),
                  menuItem(
                    context,
                    Icons.directions_boat,
                    "Kapal",
                    "Layanan tiket kapal online.",
                  ),
                  menuItem(
                    context,
                    Icons.directions_bus,
                    "Bus",
                    "Pesan tiket bus antar kota.",
                  ),
                  menuItem(
                    context,
                    Icons.local_taxi,
                    "Travel",
                    "Layanan travel terpercaya.",
                  ),
                  menuItem(
                    context,
                    Icons.map,
                    "Wisata",
                    "Temukan inasi favorit.",
                  ),
                  menuItem(
                    context,
                    Icons.discount,
                    "Promo",
                    "Dapatkan diskon menarik.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.shade400,
                      Colors.lightBlue.shade200,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "PROMO SPESIAL",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                      ),
                    SizedBox(height: 8),
                    Text(
                      "Diskon hingga 50% untuk pemesanan hotel dan tiket pesawat.",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}