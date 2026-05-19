# Jadwal Sholat - Flutter App
Tugas Mobile Programming | Data: github.com/lakuapik/jadwalsholatorg

## Fitur
- Search kota (451 kota Indonesia, dengan autocomplete)
- Jadwal sholat bulan ini secara otomatis
- Highlight hari ini dengan label "HARI INI"
- Detail lengkap per hari (tap tanggal)
- Navigasi antar halaman

## Setup di VS Code

### 1. Pastikan Flutter sudah terinstall
flutter doctor

### 2. Buat project baru
flutter create jadwal_sholat
cd jadwal_sholat

### 3. Salin file dari ZIP ini
- Ganti seluruh isi folder lib/ dengan file dari zip ini
- Ganti pubspec.yaml dengan file dari zip ini
- Ganti android/app/src/main/AndroidManifest.xml

### 4. Install dependency
flutter pub get

### 5. Jalankan
flutter run
(atau tekan F5 di VS Code)

## Struktur File
lib/
  main.dart                      <- Entry point
  models/jadwal_sholat.dart      <- Model Dart dari JSON
  services/api_service.dart      <- Fetch data GitHub API
  screens/home_screen.dart       <- Halaman utama + search
  screens/detail_screen.dart     <- Detail jadwal per hari

## API Data
- kota.json: https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master/kota.json
- jadwal: https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master/adzan/{kota}/{tahun}/{bulan}.json

## Konsep yang dipelajari
- JSON -> Dart Model (fromJson / toJson)
- HTTP Request dengan package http
- StatefulWidget + setState
- Navigator.push() untuk navigasi
- Autocomplete widget untuk search
- ListView.builder
