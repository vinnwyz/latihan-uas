import 'kamar.dart';
import 'layanan_tambahan.dart';

class KamarVIP extends Kamar with LayananTambahan {
  final String _fasilitasEkstra;
  double _biayaLayanan = 0;

  KamarVIP(super.nomorKamar, super.tipeKamar, super.hargaPerMalam, this._fasilitasEkstra);

  String get getFasilitasEkstra => _fasilitasEkstra;
  double get getBiayaLayanan => _biayaLayanan;

  set setBiayaLayanan(double biaya) {
    _biayaLayanan = biaya;
  }

  // Override method superclass untuk menambahkan biaya layanan sarapan
  @override
  double hitungTotalBayar(int malam) {
    return (getHargaPerMalam * malam) + _biayaLayanan;
  }
}