import 'package:flutter/material.dart';
import '../db/db_helper.dart';

class AddEditPage extends StatefulWidget {
  final Map<String, dynamic>? data;
  const AddEditPage({super.key, this.data});

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final db = DatabaseService.instance;
  final formKey = GlobalKey<FormState>();
  final namaCtrl = TextEditingController();
  final jabatanCtrl = TextEditingController();
  final gajiCtrl = TextEditingController();
  final tunjCtrl = TextEditingController();
  final potCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      namaCtrl.text = widget.data!['nama'];
      jabatanCtrl.text = widget.data!['jabatan'];
      gajiCtrl.text = widget.data!['gajiPokok'].toString();
      tunjCtrl.text = widget.data!['tunjangan'].toString();
      potCtrl.text = widget.data!['potongan'].toString();
    }
  }

  void simpanData() async {
    double gaji = double.tryParse(gajiCtrl.text) ?? 0;
    double tunj = double.tryParse(tunjCtrl.text) ?? 0;
    double pot = double.tryParse(potCtrl.text) ?? 0;
    double total = gaji + tunj - pot;

    final Map<String, dynamic> row = {
      'nama': namaCtrl.text,
      'jabatan': jabatanCtrl.text,
      'gajiPokok': gaji,
      'tunjangan': tunj,
      'potongan': pot,
      'total': total,
    };

    if (widget.data == null) {
      await db.tambahData(row);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Data berhasil ditambah")));
      }
    } else {
      await db.ubahData(row, widget.data!['id']);
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Data berhasil diupdate")));
      }
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.data == null ? "Tambah Karyawan" : "Edit Karyawan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: namaCtrl,
                decoration: const InputDecoration(labelText: "Nama Karyawan"),
              ),
              TextFormField(
                controller: jabatanCtrl,
                decoration: const InputDecoration(labelText: "Jabatan"),
              ),
              TextFormField(
                controller: gajiCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Gaji Pokok"),
              ),
              TextFormField(
                controller: tunjCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Tunjangan"),
              ),
              TextFormField(
                controller: potCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Potongan"),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: simpanData,
                icon: const Icon(Icons.save),
                label: const Text("Simpan Data"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
