import 'package:flutter/material.dart';
import 'dashboard_siswa.dart';
import 'dashboard_guru.dart';

void main() {
  runApp(const PandaApp());
}

class PandaApp extends StatelessWidget {
  const PandaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PANDA - Darul Hikam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0A2342),
        scaffoldBackgroundColor: Colors.white,

        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF0A2342),
          secondary: const Color(0xFF2E8B57),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A2342),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E8B57),
            foregroundColor: Colors.white,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      home: const DummyLoginScreen(),
    );
  }
}

class DummyLoginScreen extends StatelessWidget {
  const DummyLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.pets, size: 80, color: Color(0xFF2E8B57)),
              const SizedBox(height: 24),

              // Judul Aplikasi
              const Text(
                'Aplikasi PANDA',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A2342),
                ),
              ),
              const SizedBox(height: 8),

              // Slogan
              const Text(
                'Pojok Aduan Nyaman dan Aman',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardSiswaScreen(),
                      ),
                    );
                  },
                  child: const Text('Masuk sebagai Siswa'),
                ),
              ),

              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardGuruScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0A2342),
                    side: const BorderSide(color: Color(0xFF0A2342), width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Masuk sebagai Guru'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
