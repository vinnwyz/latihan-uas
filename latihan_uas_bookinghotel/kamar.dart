class Kamar {
  final int _nomorKamar;
  final String _tipeKamar;
  final double _hargaPerMalam;

  Kamar(this._nomorKamar, this._tipeKamar, this._hargaPerMalam);

  int get getNomorKamar => _nomorKamar;
  String get getTipeKamar => _tipeKamar;
  double get getHargaPerMalam => _hargaPerMalam;

  // Method dasar yang dapat di-override oleh subclass (Polymorphism)
  double hitungTotalBayar(int malam) {
    return _hargaPerMalam * malam;
  }
}