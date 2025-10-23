// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import '../models/antique_clock.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final List<AntiqueClock> _clocks = [
    AntiqueClock(
      name: 'Grandfather Clock',
      era: 'Abad ke-18',
      origin: 'Inggris',
      description: 'Jam berdiri tinggi dengan dentang khas dari kayu ek.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a8/Spb_Fountain_House_asv2019-09_img07.jpg/640px-Spb_Fountain_House_asv2019-09_img07.jpg',
      price: 125.0,
    ),
    AntiqueClock(
      name: 'Mantel Clock',
      era: 'Abad ke-19',
      origin: 'Prancis',
      description: 'Jam dekoratif dari perunggu dengan ornamen floral.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8b/Mantel_clock%2C_made_by_Christopher_M%C3%BCller_in_Augsburg_in_the_third_quarter_of_the_17th_century.jpg/640px-Mantel_clock%2C_made_by_Christopher_M%C3%BCller_in_Augsburg_in_the_third_quarter_of_the_17th_century.jpg',
      price: 45.5,
    ),
    AntiqueClock(
      name: 'Cuckoo Clock',
      era: 'Abad ke-18',
      origin: 'Jerman',
      description: 'Jam kayu dengan mekanisme burung yang muncul tiap jam.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Cuckoo_clock%2C_ca._1870.jpeg/640px-Cuckoo_clock%2C_ca._1870.jpeg',
      price: 85.0,
    ),
    AntiqueClock(
      name: 'Bracket Clock',
      era: 'Abad ke-17',
      origin: 'Belanda',
      description: 'Jam portabel dengan pegangan dan casing eboni.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/Bracket_Clock_MET_241216.jpg/320px-Bracket_Clock_MET_241216.jpg',
      price: 210.0,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Inventaris Jam Antik'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Daftar'),
              Tab(text: 'Galeri'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // 🔹 TAB 1: DAFTAR (dengan gambar & harga)
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _clocks.length,
              itemBuilder: (context, index) {
                final clock = _clocks[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        clock.imageUrl.trim(),
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.access_time, size: 40, color: Colors.brown);
                        },
                      ),
                    ),
                    title: Text(
                      clock.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 62, 39, 35)),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${clock.era} • ${clock.origin}'),
                        const SizedBox(height: 4),
                        Text(
                          clock.formattedPrice,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.brown,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.brown),
                    onTap: () {
                      Navigator.pushNamed(context, '/detail', arguments: clock);
                    },
                  ),
                );
              },
            ),
            // 🔹 TAB 2: GALERI
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _clocks.length,
                itemBuilder: (context, index) {
                  final clock = _clocks[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            clock.imageUrl.trim(),
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.access_time, size: 50, color: Colors.brown);
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          clock.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 62, 39, 35),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          clock.formattedPrice,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.brown,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}