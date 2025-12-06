class Produk {
  String? id;
  String? kodeProduk;
  String? namaProduk;
  var hargaProduk;
  var jumlahProduk;
  String? tgl_masuk;
  Produk({this.id, this.kodeProduk, this.namaProduk, this.hargaProduk, this.jumlahProduk, this.tgl_masuk});
  factory Produk.fromJson(Map<String, dynamic> obj) {
    return Produk(
      id: obj['id'],
      kodeProduk: obj['kode_produk'],
      namaProduk: obj['nama_produk'],
      hargaProduk: obj['harga'],
      jumlahProduk: obj['jumlah'],
      tgl_masuk: obj['tgl_masuk']);
  }
}