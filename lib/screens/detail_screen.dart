import 'package:flutter/material.dart';
import '../models/jadwal_sholat.dart';

class DetailScreen extends StatelessWidget {
  final JadwalSholat jadwal;
  const DetailScreen({super.key, required this.jadwal});

  @override
  Widget build(BuildContext context) {
    final waktuSholat = [
      {'nama': 'Imsyak',  'jam': jadwal.imsyak, 'icon': Icons.nightlight_round,   'desc': 'Batas makan sahur',   'color': const Color(0xFF3F51B5)},
      {'nama': 'Shubuh',  'jam': jadwal.shubuh, 'icon': Icons.wb_twilight,         'desc': 'Sholat Subuh',        'color': const Color(0xFF00897B)},
      {'nama': 'Terbit',  'jam': jadwal.terbit, 'icon': Icons.wb_sunny_outlined,   'desc': 'Matahari terbit',     'color': const Color(0xFFF57F17)},
      {'nama': 'Dhuha',   'jam': jadwal.dhuha,  'icon': Icons.wb_sunny,            'desc': 'Sholat Dhuha',        'color': const Color(0xFFFF8F00)},
      {'nama': 'Dzuhur',  'jam': jadwal.dzuhur, 'icon': Icons.light_mode,          'desc': 'Sholat Dzuhur',       'color': const Color(0xFFE65100)},
      {'nama': 'Ashr',    'jam': jadwal.ashr,   'icon': Icons.wb_cloudy,           'desc': 'Sholat Ashar',        'color': const Color(0xFF6D4C41)},
      {'nama': 'Magrib',  'jam': jadwal.magrib, 'icon': Icons.wb_twilight,         'desc': 'Sholat Maghrib',      'color': const Color(0xFF880E4F)},
      {'nama': "Isya'",   'jam': jadwal.isya,   'icon': Icons.nightlight,          'desc': "Sholat Isya",         'color': const Color(0xFF1A237E)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(jadwal.tanggal),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.teal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: const Text('Waktu Sholat Lengkap',
                style: TextStyle(color: Colors.white70, fontSize: 14)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: waktuSholat.length,
              itemBuilder: (context, index) {
                final item = waktuSholat[index];
                final color = item['color'] as Color;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 1,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    leading: Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10)),
                      child: Icon(item['icon'] as IconData, color: color, size: 24),
                    ),
                    title: Text(item['nama'] as String,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    subtitle: Text(item['desc'] as String,
                        style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                    trailing: Text(item['jam'] as String,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
                            color: color, letterSpacing: 0.5)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
