mixin LayananTambahan {
  double hitungBiayaSarapan(int jumlahOrang, int malam) {
    // Tarif sarapan Rp 50.000 per orang per malam
    return 50000.0 * jumlahOrang * malam;
  }
}