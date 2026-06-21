import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String nama = 'Rahma Dwi Novita';
  String status = 'Mahasiswa';
  String jurusan = 'S1 Teknik Informatika';
  String kampus = 'STMIK Widya Utama';
  String email = 'rahma@email.com';
  String noHp = '081234567890';
  String emoji = '🧑‍💻';

  final List<String> emojiList = ['🧑‍💻', '👩‍💼', '👨‍💼', '👩‍🎓', '👨‍🎓', '🧑‍🎨', '👩‍💻', '🧑‍🔬'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Profil Saya', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                        GestureDetector(
                          onTap: () => _showPengaturan(context),
                          child: Icon(Icons.settings_outlined, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Avatar
                    Stack(
                      children: [
                        Container(
                          width: 80, height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C63FF).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(child: Text(emoji, style: const TextStyle(fontSize: 40))),
                        ),
                        Positioned(
                          bottom: 0, right: 0,
                          child: GestureDetector(
                            onTap: () => _showGantiEmoji(context),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6C63FF),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.edit, color: Colors.white, size: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Text(nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                    const SizedBox(height: 2),
                    Text(status, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                    const SizedBox(height: 2),
                    Text(jurusan, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                    const SizedBox(height: 2),
                    Text(kampus, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C63FF).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(email, style: const TextStyle(fontSize: 11, color: Color(0xFF6C63FF), fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(height: 20),

                    // Stats
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatItem(count: '12', label: '📄', desc: 'Lamaran'),
                        Container(width: 1, height: 40, color: Colors.grey[200]),
                        _StatItem(count: '5', label: '🔖', desc: 'Tersimpan'),
                        Container(width: 1, height: 40, color: Colors.grey[200]),
                        _StatItem(count: '8', label: '✅', desc: 'Diterima'),
                        Container(width: 1, height: 40, color: Colors.grey[200]),
                        _StatItem(count: '250', label: '👁️', desc: 'Dilihat'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Menu
              Container(
                color: Colors.white,
                child: Column(
                  children: [
                    _MenuItem(icon: Icons.edit_outlined, label: 'Edit Profil', color: const Color(0xFF6C63FF), onTap: () => _showEditProfil(context)),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[100]),
                    _MenuItem(icon: Icons.history_outlined, label: 'Riwayat Lamaran', color: const Color(0xFF6C63FF), onTap: () => _showHistory(context)),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[100]),
                    _MenuItem(icon: Icons.card_membership_outlined, label: 'Sertifikat', color: const Color(0xFF6C63FF), onTap: () => _showSertifikat(context)),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[100]),
                    _MenuItem(icon: Icons.settings_outlined, label: 'Pengaturan', color: const Color(0xFF6C63FF), onTap: () => _showPengaturan(context)),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[100]),
                    _MenuItem(icon: Icons.logout, label: 'Logout', color: Colors.redAccent, isRed: true, onTap: () => _showLogout(context)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Ganti emoji avatar
  void _showGantiEmoji(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pilih Avatar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: emojiList.map((e) => GestureDetector(
                onTap: () {
                  setState(() => emoji = e);
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: emoji == e ? const Color(0xFF6C63FF).withOpacity(0.15) : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(14),
                    border: emoji == e ? Border.all(color: const Color(0xFF6C63FF), width: 2) : null,
                  ),
                  child: Center(child: Text(e, style: const TextStyle(fontSize: 30))),
                ),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Edit profil
  void _showEditProfil(BuildContext context) {
    final namaC = TextEditingController(text: nama);
    final statusC = TextEditingController(text: status);
    final jurusanC = TextEditingController(text: jurusan);
    final kampusC = TextEditingController(text: kampus);
    final emailC = TextEditingController(text: email);
    final noHpC = TextEditingController(text: noHp);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Edit Profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.close, size: 18),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _InputField(label: 'Nama Lengkap', controller: namaC, icon: Icons.person_outline),
              const SizedBox(height: 12),
              _InputField(label: 'Status', controller: statusC, icon: Icons.badge_outlined),
              const SizedBox(height: 12),
              _InputField(label: 'Jurusan', controller: jurusanC, icon: Icons.school_outlined),
              const SizedBox(height: 12),
              _InputField(label: 'Kampus', controller: kampusC, icon: Icons.account_balance_outlined),
              const SizedBox(height: 12),
              _InputField(label: 'Email', controller: emailC, icon: Icons.email_outlined, type: TextInputType.emailAddress),
              const SizedBox(height: 12),
              _InputField(label: 'No. HP', controller: noHpC, icon: Icons.phone_outlined, type: TextInputType.phone),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi tidak boleh kosong
                    if (namaC.text.trim().isEmpty || emailC.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text('Nama dan email tidak boleh kosong!'),
                          backgroundColor: Colors.redAccent,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      );
                      return;
                    }
                    // Update state
                    setState(() {
                      nama = namaC.text.trim();
                      status = statusC.text.trim();
                      jurusan = jurusanC.text.trim();
                      kampus = kampusC.text.trim();
                      email = emailC.text.trim();
                      noHp = noHpC.text.trim();
                    });
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('✅ Profil berhasil diperbarui!'),
                        backgroundColor: const Color(0xFF6C63FF),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Simpan Perubahan', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSertifikat(BuildContext context) {
    final sertifikats = [
      {'icon': '🎨', 'title': 'UI/UX Design Fundamentals', 'issuer': 'Dicoding Indonesia', 'date': 'Januari 2025', 'color': const Color(0xFF6C63FF)},
      {'icon': '💻', 'title': 'Frontend Web Development', 'issuer': 'Progate', 'date': 'Maret 2025', 'color': const Color(0xFF4ECDC4)},
      {'icon': '📊', 'title': 'Data Analytics Basics', 'issuer': 'Google', 'date': 'Mei 2025', 'color': const Color(0xFF00AA5B)},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (_, controller) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Sertifikat Saya', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  controller: controller,
                  itemCount: sertifikats.length,
                  itemBuilder: (_, i) {
                    final s = sertifikats[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: (s['color'] as Color).withOpacity(0.3)),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(color: (s['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                            child: Center(child: Text(s['icon'] as String, style: const TextStyle(fontSize: 22))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s['title'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                                Text(s['issuer'] as String, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                                Text(s['date'] as String, style: TextStyle(fontSize: 11, color: Colors.grey[400])),
                              ],
                            ),
                          ),
                          Icon(Icons.download_outlined, color: s['color'] as Color, size: 22),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPengaturan(BuildContext context) {
    bool notifOn = true;
    bool darkMode = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Pengaturan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    SwitchListTile(
                      value: notifOn,
                      onChanged: (val) => setModalState(() => notifOn = val),
                      activeColor: const Color(0xFF6C63FF),
                      title: const Text('Notifikasi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      subtitle: Text('Terima info lowongan terbaru', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                      secondary: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.notifications_outlined, color: Color(0xFF6C63FF), size: 18),
                      ),
                    ),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[200]),
                    SwitchListTile(
                      value: darkMode,
                      onChanged: (val) => setModalState(() => darkMode = val),
                      activeColor: const Color(0xFF6C63FF),
                      title: const Text('Mode Gelap', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      subtitle: Text('Ubah tampilan aplikasi', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                      secondary: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.dark_mode_outlined, color: Color(0xFF6C63FF), size: 18),
                      ),
                    ),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[200]),
                    ListTile(
                      leading: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.language_outlined, color: Color(0xFF6C63FF), size: 18),
                      ),
                      title: const Text('Bahasa', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      subtitle: const Text('Indonesia', style: TextStyle(fontSize: 12)),
                      trailing: const Icon(Icons.chevron_right, size: 18),
                    ),
                    Divider(height: 1, indent: 20, endIndent: 20, color: Colors.grey[200]),
                    ListTile(
                      leading: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: const Color(0xFF6C63FF).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.lock_outline, color: Color(0xFF6C63FF), size: 18),
                      ),
                      title: const Text('Ubah Password', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      trailing: const Icon(Icons.chevron_right, size: 18),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('✅ Pengaturan disimpan!'),
                        backgroundColor: const Color(0xFF6C63FF),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Simpan Pengaturan', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHistory(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Riwayat Lamaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 14),
            _HistoryItem(title: 'UI/UX Design Intern', company: 'Dicoding Indonesia', status: 'Diproses', statusColor: Colors.orange),
            _HistoryItem(title: 'Frontend Developer Intern', company: 'Tokopedia', status: 'Diterima', statusColor: Colors.green),
            _HistoryItem(title: 'Marketing Intern', company: 'Ruang Guru', status: 'Ditolak', statusColor: Colors.red),
          ],
        ),
      ),
    );
  }

  void _showLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('Apakah kamu yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// Widget helpers
class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType type;
  const _InputField({required this.label, required this.controller, required this.icon, this.type = TextInputType.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: type,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF6C63FF), size: 18),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5)),
          ),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String count;
  final String label;
  final String desc;
  const _StatItem({required this.count, required this.label, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        Text(label, style: const TextStyle(fontSize: 14)),
        Text(desc, style: TextStyle(fontSize: 10, color: Colors.grey[500])),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isRed;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.color, required this.onTap, this.isRed = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: isRed ? Colors.redAccent : const Color(0xFF1A1A2E))),
      trailing: Icon(Icons.chevron_right, color: Colors.grey[400], size: 20),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final String title;
  final String company;
  final String status;
  final Color statusColor;
  const _HistoryItem({required this.title, required this.company, required this.status, required this.statusColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            Text(company, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: Text(status, style: TextStyle(fontSize: 11, color: statusColor, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}