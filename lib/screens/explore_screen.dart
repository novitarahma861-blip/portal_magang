import 'package:flutter/material.dart';
import '../models/job_model.dart';
import '../widgets/job_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedLokasi = 'Lokasi';
  String _selectedTipe = 'Tipe Kerja';
  String _selectedGaji = 'Gaji';
  String _searchQuery = '';

  List<JobModel> get _filteredJobs {
    return dummyJobs.where((job) {
      if (_searchQuery.isEmpty) return true;
      return job.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          job.company.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Explore', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                      Icon(Icons.notifications_outlined, color: Colors.grey[600]),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 44,
                    decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
                    child: TextField(
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: InputDecoration(
                        hintText: 'Cari lowongan atau perusahaan...',
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                        prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 20),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _FilterChip(label: _selectedLokasi, onTap: () => _showFilter(context, 'Lokasi', ['Jakarta', 'Bandung', 'Yogyakarta', 'Remote'], (v) => setState(() => _selectedLokasi = v))),
                      const SizedBox(width: 8),
                      _FilterChip(label: _selectedTipe, onTap: () => _showFilter(context, 'Tipe Kerja', ['Magang', 'Full-time', 'Part-time'], (v) => setState(() => _selectedTipe = v))),
                      const SizedBox(width: 8),
                      _FilterChip(label: _selectedGaji, onTap: () => _showFilter(context, 'Gaji', ['< 1 Juta', '1-2 Juta', '> 2 Juta'], (v) => setState(() => _selectedGaji = v))),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${_filteredJobs.length} lowongan ditemukan', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  Text('Lihat semua...', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
            Expanded(
              child: _filteredJobs.isEmpty
                  ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('🔍', style: TextStyle(fontSize: 48)), SizedBox(height: 12), Text('Lowongan tidak ditemukan', style: TextStyle(color: Colors.grey))]))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _filteredJobs.length,
                      itemBuilder: (_, i) => JobCard(job: _filteredJobs[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilter(BuildContext context, String title, List<String> options, Function(String) onSelect) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ...options.map((opt) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(opt, style: const TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.chevron_right, size: 18),
              onTap: () { onSelect(opt); Navigator.pop(context); },
            )),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isSelected = label != 'Lokasi' && label != 'Tipe Kerja' && label != 'Gaji';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6C63FF) : const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(fontSize: 12, color: isSelected ? Colors.white : Colors.grey[700], fontWeight: FontWeight.w500)),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 14, color: isSelected ? Colors.white : Colors.grey[600]),
          ],
        ),
      ),
    );
  }
}