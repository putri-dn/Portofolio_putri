import 'package:flutter/material.dart';

// ZONA 1: DATA MODEL (OOP)
class ProfilDiri {
  final String nama;
  final String julukan;
  final String bio;
  final String fotoPath;
  final List<String> daftarHobi;
  final String asalKota;
  final String mottoHidup;
  final String instagram;

  const ProfilDiri({
    required this.nama,
    required this.julukan,
    required this.bio,
    required this.fotoPath,
    required this.daftarHobi,
    required this.asalKota,
    required this.mottoHidup,
    required this.instagram,
  });
}

void main() {
  runApp(const AplikasiPortofolio());
}

class AplikasiPortofolio extends StatelessWidget {
  const AplikasiPortofolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portofolio Putri',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  final dataSaya = const ProfilDiri(
    nama: 'Putri Dwi Novianti',
    julukan: 'Putri',
    bio: 'Halo! Saya Putri dari Cilacap. Saya suka menonton film dan journaling. '
        'Aplikasi ini adalah portofolio saya yang dibuat menggunakan Flutter.',
    fotoPath: 'assets/foto.jpeg',
    daftarHobi: [
      'Menonton Film',
      'Journaling',
      'Belajar Flutter',
      'Desain Aplikasi',
    ],
    asalKota: 'Cilacap',
    mottoHidup: 'Beauty, Brain, Behavior.',
    instagram: '@hyputt.dn',
  );

  int jumlahApresiasi = 0;
  bool isAvailable = true;
  bool tampilkanMotto = false;

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portofolio Putri'),
        centerTitle: true,
        backgroundColor: warna.inversePrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _kartuIdentitas(warna),
              const SizedBox(height: 24),
              _judul('Hobi & Minat Saya'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: dataSaya.daftarHobi.map((hobi) {
                  return Chip(
                    label: Text(hobi),
                    backgroundColor: warna.primaryContainer,
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      jumlahApresiasi++;
                    });
                  },
                  icon: const Icon(Icons.favorite),
                  label: Text('Beri Apresiasi ($jumlahApresiasi)'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _judul('Kontak & Info'),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.camera_alt, color: warna.primary),
                      title: const Text('Instagram'),
                      subtitle: Text(dataSaya.instagram),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.location_on, color: warna.primary),
                      title: const Text('Asal Kota'),
                      subtitle: Text(dataSaya.asalKota),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  setState(() {
                    tampilkanMotto = !tampilkanMotto;
                  });
                },
                icon: Icon(tampilkanMotto ? Icons.visibility_off : Icons.auto_awesome),
                label: Text(tampilkanMotto ? 'Sembunyikan Motto' : 'Lihat Motto Hidup'),
              ),
              if (tampilkanMotto) ...[
                const SizedBox(height: 12),
                Card(
                  color: warna.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      dataSaya.mottoHidup,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                        color: warna.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _judul(String teks) {
    return Text(
      teks,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _kartuIdentitas(ColorScheme warna) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ClipOval(
              child: Image.asset(
                dataSaya.fotoPath,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,
                    height: 120,
                    color: warna.primaryContainer,
                    child: Icon(Icons.person, size: 64, color: warna.primary),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              dataSaya.nama,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              dataSaya.julukan,
              style: TextStyle(fontSize: 15, color: Colors.grey[600]),
            ),
            const SizedBox(height: 14),
            ActionChip(
              avatar: Icon(
                Icons.circle,
                size: 12,
                color: isAvailable ? Colors.green : Colors.orange,
              ),
              label: Text(isAvailable ? 'Siap Berkolaborasi' : 'Sedang Fokus Belajar'),
              onPressed: () {
                setState(() {
                  isAvailable = !isAvailable;
                });
              },
            ),
            const Divider(height: 30),
            Text(
              dataSaya.bio,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
