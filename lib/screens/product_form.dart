import 'package:flutter/material.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = "";
  int _price = 0;
  String _description = "";
  String _category = "";
  String _thumbnail = "";
  bool _isFeatured = false; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Produk"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Nama produk
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Nama Produk",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _name = value),
              validator: (value) =>
                  (value == null || value.isEmpty) ? "Nama tidak boleh kosong" : null,
            ),
            const SizedBox(height: 16),

            // Harga
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Harga (Rp)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() => _price = int.tryParse(value) ?? 0);
              },
              validator: (value) {
                if (value == null || value.isEmpty) return "Harga tidak boleh kosong";
                final number = int.tryParse(value);
                if (number == null || number <= 0) return "Harga harus lebih dari 0";
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Deskripsi
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              onChanged: (value) => setState(() => _description = value),
              validator: (value) =>
                  (value == null || value.isEmpty) ? "Deskripsi tidak boleh kosong" : null,
            ),
            const SizedBox(height: 16),

            // Kategori
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Kategori",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _category = value),
              validator: (value) =>
                  (value == null || value.isEmpty) ? "Kategori tidak boleh kosong" : null,
            ),
            const SizedBox(height: 16),

            // Thumbnail URL
            TextFormField(
              decoration: const InputDecoration(
                labelText: "URL Thumbnail",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
              onChanged: (value) => setState(() => _thumbnail = value),
              validator: (value) {
                if (value == null || value.isEmpty) return "URL tidak boleh kosong";
                if (!Uri.parse(value).isAbsolute) return "Masukkan URL yang valid";
                return null;
              },
            ),
            const SizedBox(height: 16),

            //  Is Featured
            SwitchListTile(
              title: const Text("isFeatured"),
              value: _isFeatured,
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (bool value) {
                setState(() {
                  _isFeatured = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Tombol simpan
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Produk Berhasil Ditambahkan!"),
                      content: SingleChildScrollView(
                        child: ListBody(
                          children: [
                            Text("Nama: $_name"),
                            Text("Harga: Rp $_price"),
                            Text("Deskripsi: $_description"),
                            Text("Kategori: $_category"),
                            Text("Thumbnail: $_thumbnail"),
                            Text("Featured: ${_isFeatured ? "Ya" : "Tidak"}"), 
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK"),
                        ),
                      ],
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
