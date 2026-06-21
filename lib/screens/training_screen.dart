import 'package:flutter/material.dart';
import '../models/job_model.dart';
import 'job_detail_screen.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final trainings = [
      {'emoji': '🎨', 'title': 'UI/UX Design Intern', 'company': 'Dicoding Indonesia', 'rating': 4.8, 'reviews': 1220, 'duration': '3 Minggu', 'isHot': false},
      {'emoji': '💻', 'title': 'Frontend Web Development', 'company': 'Progate', 'rating': 4.7, 'reviews': 1300, 'duration': '2 Minggu', 'isHot': true},
      {'emoji': '📈', 'title': 'Digital Marketing', 'company': 'Google Skillshop', 'rating': 4.0, 'reviews': 2398, 'duration': '1 Minggu', 'isHot': true},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Training', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                  Icon(Icons.notifications_outlined, color: Colors.grey[600]),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 44,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari pelatihan...',
                    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 20),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Rekomendasi Untukmu', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                  Text('Lihat semua...', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: trainings.length,
                itemBuilder: (_, i) {
                  final t = trainings[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => JobDetailScreen(job: dummyJobs[i]))),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 52, height: 52,
                            decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                            child: Center(child: Text(t['emoji'] as String, style: const TextStyle(fontSize: 24))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t['title'] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                                const SizedBox(height: 2),
                                Text(t['company'] as String, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.access_time, size: 12, color: Colors.grey[400]),
                                    const SizedBox(width: 4),
                                    Text(t['duration'] as String, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                                    const SizedBox(width: 10),
                                    Icon(Icons.star, size: 12, color: Colors.amber[600]),
                                    const SizedBox(width: 2),
                                    Text('${t['rating']} (${t['reviews']})', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (t['isHot'] as bool)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: const Text('Hot', style: TextStyle(fontSize: 11, color: Colors.orange, fontWeight: FontWeight.w700)),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}