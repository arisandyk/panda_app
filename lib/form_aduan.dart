import 'package:flutter/material.dart';

class FormAduanScreen extends StatefulWidget {
  const FormAduanScreen({super.key});

  @override
  State<FormAduanScreen> createState() => _FormAduanScreenState();
}

class _FormAduanScreenState extends State<FormAduanScreen> {
  String? selectedCategory;
  final TextEditingController _ceritaController = TextEditingController();

  final List<Map<String, dynamic>> categories = [
    {
      'title': 'Aku Susah Belajar',
      'icon': Icons.menu_book,
      'color': Colors.amber,
    },
    {'title': 'Masalah Teman', 'icon': Icons.people_alt, 'color': Colors.green},
    {
      'title': 'Aku Tidak Nyaman (Bullying)',
      'icon': Icons.warning_rounded,
      'color': Colors.redAccent,
    },
    {
      'title': 'Aku Ingin Cerita',
      'icon': Icons.chat_bubble,
      'color': Colors.blueAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulir Aduan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Apa yang ingin kamu ceritakan?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2342),
              ),
            ),
            const SizedBox(height: 20),

            ...categories.map((cat) {
              bool isSelected = selectedCategory == cat['title'];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      selectedCategory = cat['title'];
                    });
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? cat['color']
                          : cat['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: isSelected ? cat['color'] : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          cat['icon'],
                          color: isSelected ? Colors.white : cat['color'],
                          size: 28,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            cat['title'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF0A2342),
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 24),

            TextField(
              controller: _ceritaController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Ceritakan detailnya di sini ya...',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Color(0xFF2E8B57),
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedCategory == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Pilih kategori dulu ya!')),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: const Color(0xFF2E8B57),
                      content: Text('Syuuush! Laporan terkirim ke WA Guru. 🚀'),
                      duration: const Duration(seconds: 3),
                    ),
                  );

                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.pop(context);
                  });
                },
                child: const Text(
                  'Kirim Cerita',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
