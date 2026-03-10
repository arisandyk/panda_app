import 'package:flutter/material.dart';
import 'detail_laporan_guru.dart';

class DashboardGuruScreen extends StatelessWidget {
  const DashboardGuruScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Guru PANDA'),
        backgroundColor: const Color(0xFF0A2342),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang, Bu Ayat!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2342),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Berikut adalah ringkasan aduan siswa hari ini.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                _buildStatCard('Total\nLaporan', '12', Colors.blueAccent),
                const SizedBox(width: 16),
                _buildStatCard('Belum\nDibaca', '3', Colors.redAccent),
              ],
            ),
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Laporan Terbaru Masuk',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A2342),
                  ),
                ),
                TextButton(onPressed: () {}, child: const Text('Lihat Semua')),
              ],
            ),
            const SizedBox(height: 8),

            _buildReportItem(
              context,
              'Adit (Kelas 5A)',
              'Aku Tidak Nyaman (Bullying)',
              'Baru saja',
              Colors.redAccent,
            ),
            _buildReportItem(
              context,
              'Siti (Kelas 4B)',
              'Aku Susah Belajar',
              '1 Jam lalu',
              Colors.amber,
            ),
            _buildReportItem(
              context,
              'Budi (Kelas 6C)',
              'Masalah Teman',
              'Kemarin',
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3), width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportItem(
    BuildContext context,
    String nama,
    String kategori,
    String waktu,
    Color catColor,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: catColor.withOpacity(0.15),
          child: Icon(Icons.assignment_late_rounded, color: catColor),
        ),
        title: Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(
              kategori,
              style: TextStyle(
                color: catColor,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              waktu,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailLaporanGuruScreen(
                nama: nama,
                kategori: kategori,
                waktu: waktu,
                catColor: catColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
