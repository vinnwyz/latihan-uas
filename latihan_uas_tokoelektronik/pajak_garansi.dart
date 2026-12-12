mixin PajakDanGaransi {
  double hitungBiayaGaransi(double hargaSatuan, int tahun) {
    // Biaya garansi tambahan 5% dari harga barang per tahun
    return hargaSatuan * 0.05 * tahun;
  }
}

