import 'dart:io';

import 'kamar.dart';
import 'kamar_reguler.dart';
import 'kamar_vip.dart';

void main() {
  bool jalan = true;
  List<Kamar> daftarBooking = [];
  int nomorUrut = 101; // Nomor kamar otomatis mulai dari 101

  void tampilMenu() {
    print('\n======================================================');
    print('-------- SISTEM MANAJEMEN BOOKING HOTEL (CLI) --------');
    print('======================================================');
    print('1. Tambah Booking Kamar');
    print('2. Lihat Semua Daftar Booking');
    print('3. Cari Booking (Berdasarkan Nomor Kamar)');
    print('4. Batalkan Booking (Hapus)');
    print('5. Keluar');
    print('======================================================');
  }

  void tambahBooking() {
    print('\n==============================');
    print('---- Tambah Booking Kamar ----');
    print('==============================');
    print('1. Kamar Reguler');
    print('2. Kamar VIP');
    print('==============================');
    stdout.write('Pilih Jenis Kamar (1/2) : ');
    var pilihKamar = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (pilihKamar) {
      case 1:
        stdout.write('Input Harga Sewa / Malam : ');
        var harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        stdout.write('Input Jumlah Kasur (1/2) : ');
        var kasur = int.tryParse(stdin.readLineSync() ?? '') ?? 1;

        var regulerBaru = KamarReguler(nomorUrut, 'Reguler', harga, kasur);
        daftarBooking.add(regulerBaru);
        print('>> Booking Kamar Reguler (No. $nomorUrut) berhasil ditambahkan!');
        nomorUrut++;
        break;

      case 2:
        stdout.write('Input Harga Sewa / Malam : ');
        var harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

        stdout.write('Pilih Fasilitas Ekstra (1. Balkon / 2. Jacuzzi) : ');
        var pilihFasilitas = int.tryParse(stdin.readLineSync() ?? '') ?? 1;
        String fasilitas = (pilihFasilitas == 2) ? 'Jacuzzi' : 'Balkon';

        var vipBaru = KamarVIP(nomorUrut, 'VIP', harga, fasilitas);

        stdout.write('Tambah paket sarapan? (ya / tidak) : ');
        var pilihSarapan = stdin.readLineSync()?.toLowerCase() ?? 'tidak';

        if (pilihSarapan == 'ya') {
          stdout.write('Input Jumlah Orang : ');
          var orang = int.tryParse(stdin.readLineSync() ?? '') ?? 1;

          stdout.write('Input Lama Menginap (malam) : ');
          var malam = int.tryParse(stdin.readLineSync() ?? '') ?? 1;

          // Memanggil method dari mixin LayananTambahan & menyimpannya lewat setter
          double biayaSarapan = vipBaru.hitungBiayaSarapan(orang, malam);
          vipBaru.setBiayaLayanan = biayaSarapan;

          print('>> Biaya sarapan ($orang org x $malam malam): Rp ${biayaSarapan.toStringAsFixed(0)}');
          print('>> Estimasi Total Bayar ($malam malam): Rp ${vipBaru.hitungTotalBayar(malam).toStringAsFixed(0)}');
        }

        daftarBooking.add(vipBaru);
        print('>> Booking Kamar VIP (No. $nomorUrut) berhasil ditambahkan!');
        nomorUrut++;
        break;

      default:
        print('>> Pilihan jenis kamar tidak valid!');
    }
  }

  void cetakDetailKamar(Kamar k) {
    print('Nomor Kamar   : ${k.getNomorKamar}');
    print('Tipe Kamar    : ${k.getTipeKamar}');
    print('Harga / Malam : Rp ${k.getHargaPerMalam.toStringAsFixed(0)}');

    if (k is KamarReguler) {
      print('Jumlah Kasur  : ${k.getJumlahKasur} Kasur');
    } else if (k is KamarVIP) {
      print('Fasilitas     : ${k.getFasilitasEkstra}');
      print('Biaya Sarapan : Rp ${k.getBiayaLayanan.toStringAsFixed(0)}');
    }
    print('------------------------------------------------------');
  }

  void lihatBooking() {
    print('\n======================================================');
    print('--------------- DAFTAR BOOKING KAMAR -----------------');
    print('======================================================');

    if (daftarBooking.isEmpty) {
      print('Belum ada data booking kamar.');
      return;
    }

    for (var k in daftarBooking) {
      cetakDetailKamar(k);
    }
  }

  void cariBooking() {
    print('\n======================================================');
    print('---------------- CARI BOOKING KAMAR ------------------');
    print('======================================================');

    if (daftarBooking.isEmpty) {
      print('Belum ada data booking kamar.');
      return;
    }

    stdout.write('Masukkan Nomor Kamar yang dicari : ');
    var noCari = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    bool ditemukan = false;
    for (var k in daftarBooking) {
      if (k.getNomorKamar == noCari) {
        print('\n>> Data Kamar Ditemukan:');
        cetakDetailKamar(k);
        ditemukan = true;
        break;
      }
    }

    if (!ditemukan) {
      print('>> Kamar dengan nomor $noCari tidak ditemukan.');
    }
  }

  void hapusBooking() {
    print('\n======================================================');
    print('-------------- BATALKAN BOOKING KAMAR ----------------');
    print('======================================================');

    if (daftarBooking.isEmpty) {
      print('Belum ada data booking untuk dihapus.');
      return;
    }

    for (var k in daftarBooking) {
      print('No. Kamar: ${k.getNomorKamar} | Tipe: ${k.getTipeKamar}');
    }
    print('------------------------------------------------------');

    stdout.write('Masukkan Nomor Kamar yang dibatalkan : ');
    var noHapus = int.tryParse(stdin.readLineSync() ?? '') ?? -1;

    int sebelum = daftarBooking.length;
    daftarBooking.removeWhere((k) => k.getNomorKamar == noHapus);

    if (daftarBooking.length < sebelum) {
      print('>> Booking untuk Nomor Kamar $noHapus berhasil dibatalkan!');
    } else {
      print('>> Nomor Kamar $noHapus tidak ditemukan.');
    }
  }

  // Loop Utama Program
  while (jalan) {
    tampilMenu();
    stdout.write('Pilih Menu (1-5) : ');
    var pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahBooking();
        break;
      case '2':
        lihatBooking();
        break;
      case '3':
        cariBooking();
        break;
      case '4':
        hapusBooking();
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