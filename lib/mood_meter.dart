import 'package:flutter/material.dart';

class MoodMeterScreen extends StatefulWidget {
  const MoodMeterScreen({super.key});

  @override
  State<MoodMeterScreen> createState() => _MoodMeterScreenState();
}

class _MoodMeterScreenState extends State<MoodMeterScreen> {
  String? selectedMood;

  final List<Map<String, dynamic>> moods = [
    {
      'label': 'Senang',
      'icon': Icons.sentiment_very_satisfied_rounded,
      'color': Colors.green,
    },
    {
      'label': 'Biasa Saja',
      'icon': Icons.sentiment_neutral_rounded,
      'color': Colors.amber,
    },
    {
      'label': 'Sedih',
      'icon': Icons.sentiment_dissatisfied_rounded,
      'color': Colors.blue,
    },
    {'label': 'Kesal', 'icon': Icons.mood_bad_rounded, 'color': Colors.red},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Meter Siswa')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Apa perasaanmu hari ini?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0A2342),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: moods.map((mood) {
                bool isSelected = selectedMood == mood['label'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMood = mood['label'];
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? mood['color'].withOpacity(0.15)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected
                            ? mood['color']
                            : Colors.grey.shade200,
                        width: isSelected ? 3 : 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          mood['icon'],
                          size: 70,
                          color: isSelected
                              ? mood['color']
                              : Colors.grey.shade400,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          mood['label'],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? mood['color']
                                : Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedMood == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Pilih perasaanmu dulu ya!'),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: const Color(0xFF2E8B57),
                      content: Text('Mood $selectedMood berhasil disimpan! 🐼'),
                      duration: const Duration(seconds: 2),
                    ),
                  );

                  Future.delayed(const Duration(seconds: 1), () {
                    Navigator.pop(context);
                  });
                },
                child: const Text(
                  'Simpan Perasaan',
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
