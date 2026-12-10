# Tugas Rutin 3 — Kalkulator IP Semester

## 1. Identitas
- **Nama**  : AZIS KURNIADI
- **NIM**   : 4243250058
- **Kelas** : PSIK24C

## 2. Tangkapan Layar
![Sesi Input dengan Data Salah](./docs/skenario.png)

## 3. Penjelasan Konsep
Di program ini, saya menerapkan error handling dengan memisahkan logika validasi ke fungsi `validasiSks`. Jika input SKS salah, fungsi ini melempar `FormatException`, yang kemudian ditangkap di `main` menggunakan blok `try/catch` agar program tidak crash dan bisa meminta input berikutnya.

Untuk perhitungan, saya memanfaatkan higher-order functions. Saya menggunakan `fold` untuk mengakumulasi total SKS dan total bobot nilai secara langsung di blok utama. Saya juga memakai `where` di fungsi `cetakKhs` untuk menyaring mata kuliah yang nilainya di bawah 2 (perlu diperbaiki), serta `sort` dengan fungsi pembanding untuk mengurutkan daftar mata kuliah dari nilai tertinggi. Pendekatan ini membuat kode lebih ringkas dan fokus pada logika datanya.

## 4. Pernyataan Penggunaan AI
Saya menggunakan AI sebagai pendamping belajar untuk memahami alur logika parsing input, penerapan null safety, dan struktur try/catch di Dart. Seluruh kode saya ketik, uji, dan modifikasi sendiri di VS Code. 