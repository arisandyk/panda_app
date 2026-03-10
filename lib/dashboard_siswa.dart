import 'package:flutter/material.dart';
import 'form_aduan.dart';
import 'mood_meter.dart';
import 'detail_status_siswa.dart';

class DashboardSiswaScreen extends StatelessWidget {
  const DashboardSiswaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beranda PANDA')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hai, Sobat PANDA! 🐼',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2342),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ada yang mau kamu ceritakan hari ini?',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            _buildMenuCard(
              context: context,
              title: 'Cerita ke PANDA',
              subtitle: 'Sampaikan masalahmu di sini ya',
              icon: Icons.edit_document,
              color: const Color(0xFF2E8B57),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormAduanScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            _buildMenuCard(
              context: context,
              title: 'Mood-ku Hari Ini',
              subtitle: 'Gimana perasaanmu sekarang?',
              icon: Icons.sentiment_satisfied_alt,
              color: const Color(0xFFE67E22),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MoodMeterScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            const Text(
              'Status Laporanku',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2342),
              ),
            ),
            const SizedBox(height: 16),

            _buildStatusItem(
              context,
              'Masalah Teman Kelas',
              'Selesai Dimediasi',
              Colors.green,
            ),
            const SizedBox(height: 8),
            _buildStatusItem(
              context,
              'Susah Belajar MTK',
              'Sedang Diproses Guru',
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3), width: 2),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(
    BuildContext context,
    String title,
    String status,
    Color statusColor,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFF0A2342), // Navy
          child: Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Text(
          status,
          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailStatusSiswaScreen(
                title: title,
                status: status,
                statusColor: statusColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
