import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import 'add_edit_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final db = DatabaseService.instance;
  List<Map<String, dynamic>> daftarGaji = [];

  @override
  void initState() {
    super.initState();
    muatData();
  }

  void muatData() async {
    final data = await db.tampilData();
    setState(() => daftarGaji = data);
  }

  void hapusData(int id) async {
    await db.hapusData(id);
    muatData();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Data berhasil dihapus")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sistem Penggajian Mobile"),
        centerTitle: true,
      ),
      body: daftarGaji.isEmpty
          ? const Center(
              child: Text(
                "Belum ada data karyawan",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: daftarGaji.length,
              itemBuilder: (context, i) {
                final d = daftarGaji[i];
                return Card(
                  elevation: 3,
                  color: Colors.white,
                  shadowColor: Colors.blue.withOpacity(0.3),
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.blueAccent),
                    title: Text(
                      d['nama'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Text(
                      "Jabatan: ${d['jabatan']}\n"
                      "Total Gaji: Rp${d['total'].toStringAsFixed(0)}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditPage(data: d),
                              ),
                            );
                            muatData();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => hapusData(d['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditPage()),
          );
          muatData();
        },
        label: const Text("Tambah Data"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
