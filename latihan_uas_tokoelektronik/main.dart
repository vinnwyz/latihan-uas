import 'dart:io';

import 'produk.dart';
import 'aksesoris.dart';
import 'laptop.dart';

void main() {
  bool jalan = true;
  List<Produk> daftarProduk = [];
  int kodeOtomatis = 1001;

  void tampilMenu() {
    print('\n======================================================');
    print('------ SISTEM INVENTARIS TOKO ELEKTRONIK (CLI) -------');
    print('======================================================');
    print('1. Tambah Produk');
    print('2. Lihat Daftar Produk & Total Aset');
    print('3. Update Stok Produk');
    print('4. Hapus Produk');
    print('5. Keluar');
    print('======================================================');
  }

  void tambahProduk() {
    print('\n==============================');
    print('------- Tambah Produk --------');
    print('==============================');
    print('1. Aksesoris');
    print('2. Laptop');
    print('==============================');
    stdout.write('Pilih Jenis Produk (1/2) : ');
    var pilihJenis = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (pilihJenis) {
      case 1:
        stdout.write('Input Nama Aksesoris : ');
        var nama = stdin.readLineSync() ?? '-';

        stdout.write('Input Harga Satuan : ');
        var harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        stdout.write('Input Jumlah Stok : ');
        var stok = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

        stdout.write('Input Kategori (Audio/Kabel/Charger) : ');
        var kategori = stdin.readLineSync() ?? 'Umum';

        var aksesorisBaru = Aksesoris(kodeOtomatis, nama, harga, stok, kategori);
        daftarProduk.add(aksesorisBaru);
        print('>> Aksesoris berhasil ditambahkan dengan Kode: $kodeOtomatis');
        kodeOtomatis++;
        break;

      case 2:
        stdout.write('Input Merk/Seri Laptop : ');
        var nama = stdin.readLineSync() ?? '-';

        stdout.write('Input Harga Satuan : ');
        var harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        stdout.write('Input Jumlah Stok : ');
        var stok = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

        stdout.write('Input Kapasitas RAM (GB) : ');
        var ram = int.tryParse(stdin.readLineSync() ?? '') ?? 8;

        var laptopBaru = Laptop(kodeOtomatis, nama, harga, stok, ram);

        stdout.write('Tambah paket garansi ekstra? (ya / tidak) : ');
        var pilihGaransi = stdin.readLineSync()?.toLowerCase() ?? 'tidak';

        if (pilihGaransi == 'ya') {
          stdout.write('Input Durasi Garansi Ekstra (tahun) : ');
          var tahun = int.tryParse(stdin.readLineSync() ?? '') ?? 1;

          // Memanggil method dari mixin PajakDanGaransi
          double biayaGaransi = laptopBaru.hitungBiayaGaransi(harga, tahun);
          laptopBaru.setBiayaGaransi = biayaGaransi;

          print('>> Biaya garansi ($tahun tahun): Rp ${biayaGaransi.toStringAsFixed(0)}');
        }

        daftarProduk.add(laptopBaru);
        print('>> Laptop berhasil ditambahkan dengan Kode: $kodeOtomatis');
        kodeOtomatis++;
        break;

      default:
        print('>> Pilihan jenis produk tidak valid!');
    }
  }

  void lihatProduk() {
    print('\n======================================================');
    print('--------------- DAFTAR PRODUK & ASET -----------------');
    print('======================================================');

    if (daftarProduk.isEmpty) {
      print('Belum ada data produk tersimpan.');
      return;
    }

    double totalSemuaAset = 0;

    for (var p in daftarProduk) {
      print('Kode Produk  : ${p.getKodeProduk}');
      print('Nama Produk  : ${p.getNamaProduk}');
      print('Harga Satuan : Rp ${p.getHarga.toStringAsFixed(0)}');
      print('Stok Tersedia: ${p.getStok} unit');

      if (p is Aksesoris) {
        print('Jenis        : Aksesoris (Kategori: ${p.getKategori})');
      } else if (p is Laptop) {
        print('Jenis        : Laptop (RAM ${p.getRamGB} GB)');
        print('Biaya Garansi: Rp ${p.getBiayaGaransi.toStringAsFixed(0)}');
      }

      // Memanggil method polimorfik hitungTotalNilai()
      double nilaiProduk = p.hitungTotalNilai();
      totalSemuaAset += nilaiProduk;
      print('Total Nilai  : Rp ${nilaiProduk.toStringAsFixed(0)}');
      print('------------------------------------------------------');
    }

    print('TOTAL KESELURUHAN ASET TOKO: Rp ${totalSemuaAset.toStringAsFixed(0)}');
    print('======================================================');
  }

  void updateStok() {
    print('\n======================================================');
    print('----------------- UPDATE STOK PRODUK -----------------');
    print('======================================================');

    if (daftarProduk.isEmpty) {
      print('Belum ada data produk untuk diperbarui.');
      return;
    }

    for (var p in daftarProduk) {
      print('Kode: ${p.getKodeProduk} | ${p.getNamaProduk} (Stok saat ini: ${p.getStok})');
    }
    print('------------------------------------------------------');

    stdout.write('Masukkan Kode Produk yang ingin diubah stoknya : ');
    var kodeCari = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    bool ditemukan = false;
    for (var p in daftarProduk) {
      if (p.getKodeProduk == kodeCari) {
        stdout.write('Masukkan Jumlah Stok Baru untuk ${p.getNamaProduk} : ');
        var stokBaru = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

        if (stokBaru >= 0) {
          p.setStok = stokBaru; // Menggunakan setter dari superclass Produk
          print('>> Stok ${p.getNamaProduk} berhasil diperbarui menjadi $stokBaru unit!');
        } else {
          print('>> Jumlah stok tidak boleh negatif!');
        }
        ditemukan = true;
        break;
      }
    }

    if (!ditemukan) {
      print('>> Produk dengan kode $kodeCari tidak ditemukan.');
    }
  }

  void hapusProduk() {
    print('\n======================================================');
    print('-------------------- HAPUS PRODUK --------------------');
    print('======================================================');

    if (daftarProduk.isEmpty) {
      print('Belum ada data produk untuk dihapus.');
      return;
    }

    for (var p in daftarProduk) {
      print('Kode: ${p.getKodeProduk} | ${p.getNamaProduk}');
    }
    print('------------------------------------------------------');

    stdout.write('Masukkan Kode Produk yang ingin dihapus : ');
    var kodeHapus = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    int sebelum = daftarProduk.length;
    daftarProduk.removeWhere((p) => p.getKodeProduk == kodeHapus);

    if (daftarProduk.length < sebelum) {
      print('>> Produk dengan kode $kodeHapus berhasil dihapus!');
    } else {
      print('>> Produk dengan kode $kodeHapus tidak ditemukan.');
    }
  }

  // Loop Utama
  while (jalan) {
    tampilMenu();
    stdout.write('Pilih Menu (1-5) : ');
    var pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahProduk();
        break;
      case '2':
        lihatProduk();
        break;
      case '3':
        updateStok();
        break;
      case '4':
        hapusProduk();
        break;
      case '5':
        jalan = false;
        print('Terima kasih! Program selesai.');
        break;
      default:
        print('>> Pilihan tidak valid, silakan masukkan angka 1-5.');
    }
  }
}