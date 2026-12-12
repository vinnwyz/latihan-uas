import 'kendaraan.dart';

class Motor extends Kendaraan {
  final int _cc;

  Motor(super.id, super.merk, super.hargaSewa, this._cc);

  int get getCc => _cc;
}