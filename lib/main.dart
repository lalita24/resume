import 'package:flutter/material.dart';

void main() {
  runApp(const ResumeApp());
}

class ResumeApp extends StatelessWidget {
  const ResumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Resume',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const ResumeHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ResumeHomePage extends StatelessWidget {
  const ResumeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Resume'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          children: [
            // รูปโปรไฟล์วงกลม
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/image/poi.jpg'),
            ),
            const SizedBox(height: 16),

            // ชื่อ-นามสกุล
            const Text(
              'นางสาวลลิตา อภัยโส',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            // ข้อมูลส่วนตัว
            const InfoRow(
              icon: Icons.location_on,
              label: 'ภูมิลำเนา',
              value: 'จังหวัดกำแพงเพชร',
            ),
            const InfoRow(
              icon: Icons.favorite,
              label: 'งานอดิเรก',
              value: 'ฟังเพลง, ดูอนิเมะ, เล่นเกม',
            ),

            const SizedBox(height: 32),

            // ประวัติการศึกษา
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '📚 ประวัติการศึกษา',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            const EducationItem(
              level: 'ประถมศึกษา',
              school: '+ โรงเรียนอนุบาลลานกระบือ',
              year: '+ จบปี 2560',
            ),
            const EducationItem(
              level: 'มัธยมศึกษาตอนต้น',
              school: '+ โรงเรียนลานกระบือวิทยา',
              year: '+ จบปี 2563',
            ),
            const EducationItem(
              level: 'มัธยมศึกษาตอนปลาย',
              school: '+ โรงเรียนลานกระบือวิทยา',
              year: '+ จบปี 2566',
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: (icon == Icons.location_on || icon == Icons.favorite)
                ? Colors.red
                : Colors.deepPurple,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$label: $value',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class EducationItem extends StatelessWidget {
  final String level;
  final String school;
  final String year;

  const EducationItem({
    super.key,
    required this.level,
    required this.school,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.school, color: Colors.black),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  level,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(school),
                Text(year),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
