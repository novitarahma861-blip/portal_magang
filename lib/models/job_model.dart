import 'package:flutter/material.dart';

class JobModel {
  final String id;
  final String title;
  final String company;
  final String location;
  final String type;
  final String category;
  final String logoEmoji;
  final Color logoColor;
  final double rating;
  final int reviewCount;
  final String salary;
  final String duration;
  final String deadline;
  final String description;
  final List<String> qualifications;
  final List<String> benefits;
  final bool isHot;

  const JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.type,
    required this.category,
    required this.logoEmoji,
    required this.logoColor,
    required this.rating,
    required this.reviewCount,
    required this.salary,
    required this.duration,
    required this.deadline,
    required this.description,
    required this.qualifications,
    required this.benefits,
    this.isHot = false,
  });
}

final List<JobModel> dummyJobs = [
  JobModel(
    id: '1',
    title: 'Data Analyst Intern',
    company: 'Gojek',
    location: 'Jakarta · Magang',
    type: 'Magang',
    category: 'IT',
    logoEmoji: '🚀',
    logoColor: const Color(0xFF00AA5B),
    rating: 4.8,
    reviewCount: 1220,
    salary: 'Rp 1.500.000',
    duration: '3 Bulan',
    deadline: '30 Juli 2025',
    description: 'Gojek membuka kesempatan magang untuk mahasiswa yang tertarik di bidang Data Analyst.',
    qualifications: [
      'Mahasiswa aktif minimal semester 4.',
      'Memahami dasar statistik dan data.',
      'Menguasai Python atau SQL.',
      'Kreatif dan komunikatif.',
      'Mampu bekerja dalam tim.',
    ],
    benefits: [
      'Sertifikat magang resmi.',
      'Pengalaman kerja di industri digital.',
      'Mentoring langsung dari profesional.',
      'Kesempatan direkrut full-time.',
    ],
    isHot: false,
  ),
  JobModel(
    id: '2',
    title: 'UI/UX Design Intern',
    company: 'Dicoding Indonesia',
    location: 'Bandung · Magang',
    type: 'Magang',
    category: 'Desain',
    logoEmoji: '🎨',
    logoColor: const Color(0xFF6C63FF),
    rating: 4.8,
    reviewCount: 1220,
    salary: 'Rp 1.200.000',
    duration: '3 Bulan',
    deadline: '15 Agustus 2025',
    description: 'Dicoding membuka kesempatan magang untuk mahasiswa yang tertarik di bidang UI/UX Design.',
    qualifications: [
      'Mahasiswa aktif minimal semester 4.',
      'Memahami dasar UI/UX Design.',
      'Menguasai Figma atau tools desain lainnya.',
      'Kreatif dan komunikatif.',
      'Mampu bekerja dalam tim.',
    ],
    benefits: [
      'Sertifikat magang resmi.',
      'Pengalaman kerja di industri digital.',
      'Mentoring langsung dari profesional.',
      'Kesempatan direkrut full-time.',
    ],
    isHot: true,
  ),
  JobModel(
    id: '3',
    title: 'Content Creator',
    company: 'Startup Media',
    location: 'Yogyakarta · Magang',
    type: 'Magang',
    category: 'Marketing',
    logoEmoji: '📱',
    logoColor: const Color(0xFFFF6B6B),
    rating: 4.5,
    reviewCount: 890,
    salary: 'Rp 800.000',
    duration: '2 Bulan',
    deadline: '20 Juli 2025',
    description: 'Bergabunglah sebagai Content Creator intern dan bantu kami membuat konten kreatif untuk berbagai platform digital.',
    qualifications: [
      'Mahasiswa aktif semua jurusan.',
      'Kreatif dan suka membuat konten.',
      'Familiar dengan media sosial.',
      'Bisa menggunakan tools editing dasar.',
    ],
    benefits: [
      'Sertifikat magang.',
      'Portofolio konten digital.',
      'Pengalaman di industri media.',
    ],
    isHot: false,
  ),
  JobModel(
    id: '4',
    title: 'Marketing Intern',
    company: 'Ruang Guru',
    location: 'Jakarta · Magang',
    type: 'Magang',
    category: 'Marketing',
    logoEmoji: '📚',
    logoColor: const Color(0xFF4ECDC4),
    rating: 4.6,
    reviewCount: 560,
    salary: 'Rp 1.000.000',
    duration: '3 Bulan',
    deadline: '10 Agustus 2025',
    description: 'Ruang Guru membuka posisi Marketing Intern untuk mendukung tim pemasaran dalam campaign digital.',
    qualifications: [
      'Mahasiswa jurusan Marketing/Komunikasi.',
      'Memahami digital marketing.',
      'Komunikatif dan proaktif.',
      'Familiar dengan Google Analytics.',
    ],
    benefits: [
      'Allowance bulanan.',
      'Sertifikat magang.',
      'Training digital marketing.',
    ],
    isHot: false,
  ),
  JobModel(
    id: '5',
    title: 'Frontend Developer Intern',
    company: 'Tokopedia',
    location: 'Remote · Magang',
    type: 'Magang',
    category: 'IT',
    logoEmoji: '🛒',
    logoColor: const Color(0xFF42A84A),
    rating: 4.9,
    reviewCount: 2100,
    salary: 'Rp 2.000.000',
    duration: '6 Bulan',
    deadline: '1 Agustus 2025',
    description: 'Bergabunglah dengan tim engineering Tokopedia dan kembangkan fitur frontend yang digunakan jutaan pengguna.',
    qualifications: [
      'Mahasiswa jurusan Teknik Informatika atau sejenisnya.',
      'Menguasai HTML, CSS, JavaScript.',
      'Pernah menggunakan React/Vue.',
      'Familiar dengan Git.',
    ],
    benefits: [
      'Gaji kompetitif.',
      'Remote working.',
      'Mentoring dari engineer senior.',
      'Kemungkinan full-time.',
    ],
    isHot: false,
  ),
];