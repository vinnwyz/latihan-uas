import 'kamar.dart';

class KamarReguler extends Kamar {
  final int _jumlahKasur;

  KamarReguler(super.nomorKamar, super.tipeKamar, super.hargaPerMalam, this._jumlahKasur);

  int get getJumlahKasur => _jumlahKasur;
}