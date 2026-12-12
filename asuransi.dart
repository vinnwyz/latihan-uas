mixin Asuransi {
  double hitungAsuransi(double hargaSewa, int hari) {
    // Biaya asuransi sebesar 10% dari harga sewa per hari dikalikan jumlah hari
    return hargaSewa * 0.1 * hari;
  }
}