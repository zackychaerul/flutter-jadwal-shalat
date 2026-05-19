import 'package:flutter/material.dart';
import '../models/jadwal_sholat.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> _kotaList = [];
  String? _selectedKota;
  List<JadwalSholat> _jadwalList = [];
  bool _loadingKota = true;
  bool _loadingJadwal = false;
  String? _error;
  final DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadKota();
  }

  Future<void> _loadKota() async {
    try {
      final list = await ApiService.getKota();
      setState(() { _kotaList = list; _loadingKota = false; });
    } catch (e) {
      setState(() { _error = 'Gagal memuat kota: $e'; _loadingKota = false; });
    }
  }

  Future<void> _loadJadwal(String kota) async {
    setState(() { _loadingJadwal = true; _jadwalList = []; _error = null; });
    try {
      final list = await ApiService.getJadwal(kota, _now.year, _now.month);
      setState(() { _jadwalList = list; _loadingJadwal = false; });
    } catch (e) {
      setState(() { _error = 'Jadwal tidak tersedia. Coba kota lain.'; _loadingJadwal = false; });
    }
  }

  String _getMonthName(int month) {
    const months = ['', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
        'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
    return months[month];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Jadwal Sholat', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header bulan
          Container(
            width: double.infinity,
            color: Colors.teal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Text(
              '${_getMonthName(_now.month)} ${_now.year}',
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ),

          // Search kota
          Padding(
            padding: const EdgeInsets.all(16),
            child: _loadingKota
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FITUR SEARCH menggunakan Autocomplete bawaan Flutter
                      Autocomplete<String>(
                        optionsBuilder: (TextEditingValue textEditingValue) {
                          if (textEditingValue.text.isEmpty) {
                            return _kotaList.take(20);
                          }
                          return _kotaList.where((kota) => kota
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase()));
                        },
                        onSelected: (String selection) {
                          setState(() => _selectedKota = selection);
                          _loadJadwal(selection);
                        },
                        displayStringForOption: (kota) => kota.toUpperCase(),
                        optionsViewBuilder: (context, onSelected, options) {
                          return Align(
                            alignment: Alignment.topLeft,
                            child: Material(
                              elevation: 4,
                              borderRadius: BorderRadius.circular(8),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxHeight: 220),
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder: (context, index) {
                                    final kota = options.elementAt(index);
                                    return ListTile(
                                      dense: true,
                                      leading: const Icon(Icons.location_city,
                                          size: 18, color: Colors.teal),
                                      title: Text(kota.toUpperCase(),
                                          style: const TextStyle(fontSize: 13)),
                                      onTap: () => onSelected(kota),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                          return TextFormField(
                            controller: controller,
                            focusNode: focusNode,
                            decoration: InputDecoration(
                              labelText: 'Cari Kota...',
                              hintText: 'Contoh: jakarta, semarang, bandung',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(color: Colors.teal, width: 2),
                              ),
                              prefixIcon: const Icon(Icons.search, color: Colors.teal),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          );
                        },
                      ),
                      if (_selectedKota != null) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.teal, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              'Menampilkan: ${_selectedKota!.toUpperCase()}',
                              style: const TextStyle(
                                  color: Colors.teal, fontWeight: FontWeight.w500, fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
          ),

          // Error
          if (_error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  border: Border.all(color: Colors.red[200]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_error!, style: const TextStyle(color: Colors.red))),
                  ],
                ),
              ),
            ),

          // Loading
          if (_loadingJadwal)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),

          // Placeholder
          if (!_loadingJadwal && _jadwalList.isEmpty && _selectedKota == null && _error == null)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.mosque_outlined, size: 64, color: Colors.teal[200]),
                    const SizedBox(height: 16),
                    Text(
                      'Ketik nama kota di atas\nuntuk melihat jadwal sholat',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[500], fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),

          // List jadwal
          if (_jadwalList.isNotEmpty)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: _jadwalList.length,
                itemBuilder: (context, index) {
                  final jadwal = _jadwalList[index];
                  final todayStr =
                      '${_now.year}-${_now.month.toString().padLeft(2, '0')}-${_now.day.toString().padLeft(2, '0')}';
                  final isToday = jadwal.tanggal == todayStr;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    elevation: isToday ? 3 : 1,
                    color: isToday ? Colors.teal[50] : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: isToday
                          ? const BorderSide(color: Colors.teal, width: 1.5)
                          : BorderSide.none,
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isToday ? Colors.teal : Colors.teal[100],
                        child: Text('${index + 1}',
                            style: TextStyle(
                                color: isToday ? Colors.white : Colors.teal[800],
                                fontWeight: FontWeight.bold)),
                      ),
                      title: Row(
                        children: [
                          Text(jadwal.tanggal,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isToday ? Colors.teal[800] : Colors.black87)),
                          if (isToday) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                  color: Colors.teal,
                                  borderRadius: BorderRadius.circular(4)),
                              child: const Text('HARI INI',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      subtitle: Text(
                        'Shubuh: ${jadwal.shubuh}  •  Dzuhur: ${jadwal.dzuhur}  •  Magrib: ${jadwal.magrib}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: const Icon(Icons.chevron_right, color: Colors.teal),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(jadwal: jadwal)),
                      ),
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
