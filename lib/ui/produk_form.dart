import 'package:flutter/material.dart';
import 'package:responsi2mobilepaket1_h1d023057/bloc/produk_bloc.dart';
import 'package:responsi2mobilepaket1_h1d023057/model/produk.dart';
import 'package:responsi2mobilepaket1_h1d023057/ui/produk_page.dart';
import 'package:responsi2mobilepaket1_h1d023057/widget/warning_dialog.dart';

// ignore: must_be_immutable
class ProdukForm extends StatefulWidget {
  Produk? produk;
  ProdukForm({Key? key, this.produk}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  String judul = "Tambah Produk Ade Mart";
  String tombolSubmit = "SIMPAN";

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();
  final _jumlahProdukTextboxController = TextEditingController();
  final _tgl_masukTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  isUpdate() {
    if (widget.produk != null) {
      setState(() {
        judul = "Ubah Produk Ade Mart";
        tombolSubmit = "UBAH";
        _kodeProdukTextboxController.text = widget.produk!.kodeProduk!;
        _namaProdukTextboxController.text = widget.produk!.namaProduk!;
        _hargaProdukTextboxController.text = widget.produk!.hargaProduk.toString();
        _jumlahProdukTextboxController.text = widget.produk!.jumlahProduk.toString();
        _tgl_masukTextboxController.text = widget.produk!.tgl_masuk.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.grey,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Form(
                key: _formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),

                    _kodeProdukTextField(),
                    const SizedBox(height: 16),

                    _namaProdukTextField(),
                    const SizedBox(height: 16),

                    _hargaProdukTextField(),
                    const SizedBox(height: 16),

                    _jumlahProdukTextField(),
                    const SizedBox(height: 16),

                    _tgl_masukTextField(),
                    const SizedBox(height: 25),

                    SizedBox(
                      height: 48,
                      child: _buttonSubmit(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Textfield modern
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade200,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget _kodeProdukTextField() {
    return TextFormField(
      decoration: _inputDecoration("Kode Produk"),
      keyboardType: TextInputType.text,
      controller: _kodeProdukTextboxController,
      validator: (value) => value!.isEmpty ? "Kode Produk harus diisi" : null,
    );
  }

  Widget _namaProdukTextField() {
    return TextFormField(
      decoration: _inputDecoration("Nama Produk"),
      controller: _namaProdukTextboxController,
      validator: (value) => value!.isEmpty ? "Nama Produk harus diisi" : null,
    );
  }

  Widget _hargaProdukTextField() {
    return TextFormField(
      decoration: _inputDecoration("Harga"),
      keyboardType: TextInputType.number,
      controller: _hargaProdukTextboxController,
      validator: (value) => value!.isEmpty ? "Harga harus diisi" : null,
    );
  }

  Widget _jumlahProdukTextField() {
    return TextFormField(
      decoration: _inputDecoration("Jumlah"),
      keyboardType: TextInputType.number,
      controller: _jumlahProdukTextboxController,
      validator: (value) => value!.isEmpty ? "Jumlah harus diisi" : null,
    );
  }

  Widget _tgl_masukTextField() {
    return TextFormField(
      decoration: _inputDecoration("Tanggal Masuk"),
      keyboardType: TextInputType.text,
      controller: _tgl_masukTextboxController,
      validator: (value) => value!.isEmpty ? "Tanggal Masuk harus diisi" : null,
    );
  }

  // Tombol modern
  Widget _buttonSubmit() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade800,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        tombolSubmit,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      onPressed: () {
        var validate = _formKey.currentState!.validate();
        if (validate && !_isLoading) {
          widget.produk != null ? ubah() : simpan();
        }
      },
    );
  }

  // LOGIC TETAP SAMA — tidak diubah
  simpan() {
    setState(() => _isLoading = true);

    Produk createProduk = Produk(id: null);
    createProduk.kodeProduk = _kodeProdukTextboxController.text;
    createProduk.namaProduk = _namaProdukTextboxController.text;
    createProduk.hargaProduk = int.parse(_hargaProdukTextboxController.text);
    createProduk.jumlahProduk = int.parse(_jumlahProdukTextboxController.text);
    createProduk.tgl_masuk = _tgl_masukTextboxController.text;

    ProdukBloc.addProduk(produk: createProduk).then((value) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const ProdukPage()),
      );
    }, onError: (error) {
      showDialog(
        context: context,
        builder: (_) => const WarningDialog(
          description: "Simpan gagal, silahkan coba lagi",
        ),
      );
    });

    setState(() => _isLoading = false);
  }

  ubah() {
    setState(() => _isLoading = true);

    Produk updateProduk = Produk(id: widget.produk!.id!);
    updateProduk.kodeProduk = _kodeProdukTextboxController.text;
    updateProduk.namaProduk = _namaProdukTextboxController.text;
    updateProduk.hargaProduk = int.parse(_hargaProdukTextboxController.text);
    updateProduk.jumlahProduk = int.parse(_jumlahProdukTextboxController.text);
    updateProduk.tgl_masuk = _tgl_masukTextboxController.text;

    ProdukBloc.updateProduk(produk: updateProduk).then((value) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const ProdukPage()),
      );
    }, onError: (error) {
      showDialog(
        context: context,
        builder: (_) => const WarningDialog(
          description: "Permintaan ubah data gagal, silahkan coba lagi",
        ),
      );
    });

    setState(() => _isLoading = false);
  }
}
