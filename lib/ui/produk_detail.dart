import 'package:flutter/material.dart';
import 'package:responsi2mobilepaket1_h1d023057/bloc/produk_bloc.dart';
import 'package:responsi2mobilepaket1_h1d023057/model/produk.dart';
import 'package:responsi2mobilepaket1_h1d023057/ui/produk_form.dart';
import 'package:responsi2mobilepaket1_h1d023057/ui/produk_page.dart';
import 'package:responsi2mobilepaket1_h1d023057/widget/warning_dialog.dart';

// ignore: must_be_immutable
class ProdukDetail extends StatefulWidget {
  Produk? produk;
  ProdukDetail({Key? key, this.produk}) : super(key: key);

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Detail Produk Ade Mart"),
        backgroundColor: Colors.grey,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // CARD DETAIL PRODUK
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailItem("Kode", widget.produk!.kodeProduk),
                    _detailItem("Nama", widget.produk!.namaProduk),
                    _detailItem("Harga", "Rp. ${widget.produk!.hargaProduk}"),
                    _detailItem("Jumlah", "${widget.produk!.jumlahProduk} Box"),
                    _detailItem("Tanggal Masuk", widget.produk!.tgl_masuk),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // BUTTON EDIT & DELETE
            _tombolHapusEdit(),
          ],
        ),
      ),
    );
  }

  // Widget untuk baris detail
  Widget _detailItem(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value!,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Tombol Edit & Delete modern
  Widget _tombolHapusEdit() {
    return Row(
      children: [
        // Tombol Edit
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade700,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("EDIT", style: TextStyle(color: Colors.white)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProdukForm(produk: widget.produk!),
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 12),

        // Tombol Delete
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("DELETE", style: TextStyle(color: Colors.white)),
            onPressed: () => confirmHapus(),
          ),
        ),
      ],
    );
  }

  // Dialog Konfirmasi Hapus
  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        // Tombol YA
        TextButton(
          child: const Text("Ya", style: TextStyle(color: Colors.red)),
          onPressed: () {
            ProdukBloc.deleteProduk(id: int.parse(widget.produk!.id!)).then(
              (value) => {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => const ProdukPage(),
                ))
              },
              onError: (error) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) => const WarningDialog(
                    description: "Hapus gagal, silahkan coba lagi",
                  ),
                );
              },
            );
          },
        ),

        // Tombol BATAL
        TextButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );

    showDialog(context: context, builder: (context) => alertDialog);
  }
}
