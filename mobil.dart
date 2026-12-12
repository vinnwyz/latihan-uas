import 'kendaraan.dart';
import 'asuransi.dart';

class Mobil extends Kendaraan with Asuransi {
  final String _transmisi;
  double _biayaAsuransi = 0;

  Mobil(super.id, super.merk, super.hargaSewa, this._transmisi);

  String get getTransmisi => _transmisi;
  double get getBiayaAsuransi => _biayaAsuransi;

  set setBiayaAsuransi(double biaya) {
    _biayaAsuransi = biaya;
  }
}