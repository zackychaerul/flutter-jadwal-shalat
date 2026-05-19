import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/jadwal_sholat.dart';

class ApiService {
  static const String _baseUrl =
      'https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master';

  // Ambil daftar seluruh kota (451 kota)
  static Future<List<String>> getKota() async {
    final response = await http.get(Uri.parse('$_baseUrl/kota.json'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.cast<String>();
    } else {
      throw Exception('Gagal memuat daftar kota');
    }
  }

  // Ambil jadwal sholat sebulan penuh
  static Future<List<JadwalSholat>> getJadwal(
    String kota, int year, int month) async {
    final monthStr = month.toString().padLeft(2, '0');
    final url = '$_baseUrl/adzan/$kota/$year/$monthStr.json';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => JadwalSholat.fromJson(json)).toList();
    } else {
      throw Exception('Jadwal tidak tersedia untuk kota "$kota"');
    }
  }
}
