// ============================================================
// lib/models/jadwal_sholat.dart
// Model Dart yang di-convert dari JSON:
// { tanggal, imsyak, shubuh, terbit, dhuha, dzuhur, ashr, magrib, isya }
// Source: https://github.com/lakuapik/jadwalsholatorg
// ============================================================

class JadwalSholat {
  final String tanggal;
  final String imsyak;
  final String shubuh;
  final String terbit;
  final String dhuha;
  final String dzuhur;
  final String ashr;
  final String magrib;
  final String isya;

  JadwalSholat({
    required this.tanggal,
    required this.imsyak,
    required this.shubuh,
    required this.terbit,
    required this.dhuha,
    required this.dzuhur,
    required this.ashr,
    required this.magrib,
    required this.isya,
  });

  // Convert JSON Map -> Dart Object
  factory JadwalSholat.fromJson(Map<String, dynamic> json) {
    return JadwalSholat(
      tanggal: json['tanggal'] ?? '',
      imsyak:  json['imsyak']  ?? '-',
      shubuh:  json['shubuh']  ?? '-',
      terbit:  json['terbit']  ?? '-',
      dhuha:   json['dhuha']   ?? '-',
      dzuhur:  json['dzuhur']  ?? '-',
      ashr:    json['ashr']    ?? '-',
      magrib:  json['magrib']  ?? '-',
      isya:    json['isya']    ?? '-',
    );
  }

  // Convert Dart Object -> JSON Map
  Map<String, dynamic> toJson() {
    return {
      'tanggal': tanggal,
      'imsyak':  imsyak,
      'shubuh':  shubuh,
      'terbit':  terbit,
      'dhuha':   dhuha,
      'dzuhur':  dzuhur,
      'ashr':    ashr,
      'magrib':  magrib,
      'isya':    isya,
    };
  }

  @override
  String toString() => 'JadwalSholat(tanggal: $tanggal, shubuh: $shubuh, magrib: $magrib)';
}
