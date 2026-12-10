import 'dart:io';

// Record untuk menyimpan data mata kuliah
typedef MataKuliah = ({String nama, int sks, String nilai});

// Fungsi konversi nilai huruf ke bobot (Spesifikasi 3)
double bobot(String huruf) {
  switch (huruf.toUpperCase()) {
    case 'A':
      return 4.0;
    case 'B':
      return 3.0;
    case 'C':
      return 2.0;
    case 'D':
      return 1.0;
    case 'E':
      return 0.0;
    default:
      throw FormatException('Nilai huruf tidak valid: $huruf');
  }
}

// Fungsi validasi SKS (Spesifikasi 4: lempar exception)
int validasiSks(String input) {
  final sks = int.tryParse(input);
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus angka 1-6, bukan "$input"');
  }
  return sks;
}

void main() {
  print('=== KALKULATOR IP SEMESTER ===\n');
  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.\n');

  // List untuk menyimpan semua mata kuliah (Spesifikasi 1: while/do-while)
  final List<MataKuliah> khs = [];

  // Loop input utama
  while (true) {
    stdout.write('Nama MK: ');
    final nama = stdin.readLineSync()?.trim() ?? '';

    // Berhenti jika nama kosong
    if (nama.isEmpty) {
      break;
    }

    stdout.write('SKS: ');
    final sksInput = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Nilai: ');
    final nilaiInput = stdin.readLineSync()?.trim() ?? '';

    // TODO: Tambahkan validasi dan simpan ke khs
  }

  // TODO: Hitung IP dan cetak KHS
  print('\nData yang dimasukkan: ${khs.length} mata kuliah');
}
