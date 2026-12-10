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

// Fungsi predikat IP (Spesifikasi 2)
String predikat(double ip) {
  if (ip >= 3.5) return 'Sangat Memuaskan';
  if (ip >= 3.0) return 'Memuaskan';
  if (ip >= 2.0) return 'Cukup';
  return 'Kurang';
}

// Fungsi cetak KHS dengan parameter bernama (Spesifikasi 2 & 6)
void cetakKhs(List<MataKuliah> data, double ip, {bool urutkan = true}) {
  print('\n=== KARTU HASIL STUDI ===');
  print('Mata Kuliah          SKS  Nilai');
  print('--------------------------------');

  for (final mk in data) {
    print(
      '${mk.nama.padRight(20)} ${mk.sks.toString().padLeft(3)}  ${mk.nilai}',
    );
  }

  print('--------------------------------');
  print('Total SKS: ${data.fold<int>(0, (sum, mk) => sum + mk.sks)}');
  print('IP Semester: ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  // Tampilkan MK dengan bobot < 2 pakai where (Spesifikasi 5)
  final mkKurang = data.where((mk) => bobot(mk.nilai) < 2).toList();
  if (mkKurang.isNotEmpty) {
    print('\nPerlu diperbaiki:');
    for (final mk in mkKurang) {
      print('- ${mk.nama}');
    }
  }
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

    try {
      final sks = validasiSks(sksInput);

      // Validasi nilai huruf
      if (!['A', 'B', 'C', 'D', 'E'].contains(nilaiInput.toUpperCase())) {
        throw FormatException(
          'Nilai harus A, B, C, D, atau E, bukan "$nilaiInput"',
        );
      }

      khs.add((nama: nama, sks: sks, nilai: nilaiInput.toUpperCase()));
    } on FormatException catch (e) {
      // Tangkap error biar program nggak crash (Spesifikasi 4)
      print('Data diabaikan: ${e.message}');
    }
  }

  // Hitung IP pakai fold (Spesifikasi 5)
  final int totalSks = khs.fold<int>(0, (sum, mk) => sum + mk.sks);
  final double totalBobot = khs.fold<double>(
    0.0,
    (sum, mk) => sum + (mk.sks * bobot(mk.nilai)),
  );
  final double ip = totalSks == 0 ? 0.0 : totalBobot / totalSks;

  // Urutkan dari nilai tertinggi pakai sort (Spesifikasi 6)
  khs.sort((a, b) => bobot(b.nilai).compareTo(bobot(a.nilai)));

  // Cetak KHS (Spesifikasi 2)
  cetakKhs(khs, ip);
  print('\nData yang dimasukkan: ${khs.length} mata kuliah');
}
