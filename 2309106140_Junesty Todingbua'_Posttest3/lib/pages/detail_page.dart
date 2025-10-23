// lib/pages/detail_page.dart
import 'package:flutter/material.dart';
import '../models/antique_clock.dart';

class DetailPage extends StatelessWidget {
  final AntiqueClock clock;

  const DetailPage({Key? key, required this.clock}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(clock.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar besar
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                clock.imageUrl.trim(),
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: Colors.brown[50],
                    child: const Center(child: Icon(Icons.access_time, size: 80, color: Colors.brown)),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // Harga
            Text(
              clock.formattedPrice,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 12),
            // Info
            _buildInfoRow('Asal', clock.origin),
            _buildInfoRow('Era', clock.era),
            const SizedBox(height: 16),
            const Text(
              'Deskripsi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 62, 39, 35)),
            ),
            const SizedBox(height: 8),
            Text(
              clock.description,
              style: const TextStyle(fontSize: 16, height: 1.5, color: Color.fromARGB(255, 78, 52, 46)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 78, 52, 46)),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Color.fromARGB(255, 93, 64, 55)),
            ),
          ),
        ],
      ),
    );
  }
}