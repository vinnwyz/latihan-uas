class Kendaraan {
  final int _id;
  final String _merk;
  final double _hargaSewa;

  Kendaraan(this._id, this._merk, this._hargaSewa);

  int get getId => _id;
  String get getMerk => _merk;
  double get getHargaSewa => _hargaSewa;
}