class Produk {
  final int _kodeProduk;
  final String _namaProduk;
  final double _harga;
  int _stok;

  Produk(this._kodeProduk, this._namaProduk, this._harga, this._stok);

  int get getKodeProduk => _kodeProduk;
  String get getNamaProduk => _namaProduk;
  double get getHarga => _harga;
  int get getStok => _stok;

  set setStok(int stokBaru) {
    if (stokBaru >= 0) {
      _stok = stokBaru;
    }
  }

  // Method untuk menghitung total nilai aset per produk
  double hitungTotalNilai() {
    return _harga * _stok;
  }
}