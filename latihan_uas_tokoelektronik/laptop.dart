import 'produk.dart';
import 'pajak_garansi.dart';

class Laptop extends Produk with PajakDanGaransi {
  final int _ramGB;
  double _biayaGaransi = 0;

  Laptop(super.kodeProduk, super.namaProduk, super.harga, super.stok, this._ramGB);

  int get getRamGB => _ramGB;
  double get getBiayaGaransi => _biayaGaransi;

  set setBiayaGaransi(double biaya) {
    _biayaGaransi = biaya;
  }

  @override
  double hitungTotalNilai() {
    return (getHarga * getStok) + _biayaGaransi;
  }
}