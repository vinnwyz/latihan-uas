import 'produk.dart';

class Aksesoris extends Produk {
  final String _kategori;

  Aksesoris(super.kodeProduk, super.namaProduk, super.harga, super.stok, this._kategori);

  String get getKategori => _kategori;
}