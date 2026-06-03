import 'package:flutter/material.dart';
import '../data/auth_service.dart';
import '../screens/auth_screen.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const List<String> _favoriteSpotOptions = [
    'Air Terjun Bioluminescent',
    'Hutan Rimba',
    'Kolam Alami',
    'Perahu Tradisional',
    'Rute Malam Bioluminescent',
  ];

  late Future<UserProfile?> _profileFuture;
  late Future<String> _favoriteSpotFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = AuthService.getCurrentUser();
    _favoriteSpotFuture = AuthService.getFavoriteSpot();
    AuthService.accountChangeNotifier.addListener(_refreshProfile);
  }

  @override
  void dispose() {
    AuthService.accountChangeNotifier.removeListener(_refreshProfile);
    super.dispose();
  }

  void _refreshProfile() {
    if (!mounted) return;
    setState(() {
      _profileFuture = AuthService.getCurrentUser();
      _favoriteSpotFuture = AuthService.getFavoriteSpot();
    });
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const AuthScreen()),
      (route) => false,
    );
  }

  Future<void> _pickFavoriteSpot(String currentSpot) async {
    final selectedSpot = await showDialog<String>(
      context: context,
      builder: (context) {
        String tempValue = currentSpot;
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Pilih Spot Favorit'),
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          actionsPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: _favoriteSpotOptions.map((spot) {
                  final selected = spot == tempValue;
                  return ListTile(
                    title: Text(spot),
                    leading: Icon(
                      selected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: selected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                    onTap: () => setState(() => tempValue = spot),
                  );
                }).toList(),
              );
            },
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(context).pop(tempValue),
              child: const Text('Pilih'),
            ),
          ],
        );
      },
    );

    if (selectedSpot == null || selectedSpot.isEmpty) return;
    await AuthService.setFavoriteSpot(selectedSpot);
    setState(() {
      _profileFuture = AuthService.getCurrentUser();
      _favoriteSpotFuture = AuthService.getFavoriteSpot();
    });
  }

  Widget _buildInfoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                color: AppColors.textHint,
                fontSize: 12,
              )),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.borderLight, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.accent, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                      color: AppColors.textHint,
                      fontSize: 12,
                    )),
                const SizedBox(height: 8),
                Text(value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
        centerTitle: true,
      ),
      body: FutureBuilder<UserProfile?>(
        future: _profileFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = snapshot.data;
          if (user == null) {
            return const Center(
              child: Text(
                'Anda belum masuk. Silakan login kembali.',
                style: TextStyle(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border:
                        Border.all(color: AppColors.borderLight, width: 0.5),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent.withValues(alpha: 0.22),
                        ),
                        child: const Center(
                          child: Text('🌊', style: TextStyle(fontSize: 38)),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                )),
                            const SizedBox(height: 6),
                            Text('@${user.username}',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 14,
                                )),
                            const SizedBox(height: 6),
                            Text(user.email,
                                style: const TextStyle(
                                  color: AppColors.textHint,
                                  fontSize: 13,
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                FutureBuilder<String>(
                  future: AuthService.getUserLevel(),
                  builder: (context, snapshot) {
                    final level = snapshot.data ?? 'Penjelajah Pemula';
                    return _buildInfoChip('Level Wisata', level);
                  },
                ),
                const SizedBox(height: 12),
                FutureBuilder<String>(
                  future: _favoriteSpotFuture,
                  builder: (context, snapshot) {
                    final spot = snapshot.data?.isNotEmpty == true
                        ? snapshot.data!
                        : 'Pilih spot favorit';
                    return GestureDetector(
                      onTap: () => _pickFavoriteSpot(snapshot.data ?? ''),
                      child: _buildInfoChip(
                        'Spot Favorit',
                        '$spot  • Ketuk untuk pilih',
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                const Text(
                  'Poin kamu berasal langsung dari kuis yang diselesaikan dan galeri yang dibuka. Level akan naik saat total poin mencapai ambang baru.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FutureBuilder<int>(
                        future: AuthService.getQuizPoints(),
                        builder: (context, snap) {
                          final val = snap.data ?? 0;
                          return _buildInfoChip('Dari Kuis', '$val poin');
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FutureBuilder<int>(
                        future: AuthService.getGalleryPoints(),
                        builder: (context, snap) {
                          final val = snap.data ?? 0;
                          return _buildInfoChip('Dari Galeri', '$val poin');
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  'Rute Rekomendasi',
                  'Jejak Bioluminescent malam ke Curug Cikaso + perahu tradisional',
                  Icons.navigation_outlined,
                ),
                const SizedBox(height: 20),
                Text('Highlight Profil',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                        )),
                const SizedBox(height: 12),
                _buildFeatureTile(
                  title: 'Rencana Petualangan Malam',
                  description:
                      'Tandai rute perahu dan sudut foto terbaik untuk menangkap cahaya alami di tepian Curug Cikaso.',
                  icon: Icons.nightlight_round,
                ),
                const SizedBox(height: 10),
                _buildFeatureTile(
                  title: 'Kartu Eksplorasi Digital',
                  description:
                      'Dapatkan rekomendasi destinasi khusus bagi pengguna yang sudah mendaftar.',
                  icon: Icons.card_membership,
                ),
                const SizedBox(height: 10),
                _buildFeatureTile(
                  title: 'Catatan Wisata Pribadi',
                  description:
                      'Simpan catatan singkat tentang pengalaman perahu, alam, dan keindahan bioluminescent.',
                  icon: Icons.note_alt,
                ),
                const SizedBox(height: 18),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.errorSurface,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: _logout,
                    child: const Text('Keluar dari Akun'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeatureTile({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight, width: 0.4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.accent, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    )),
                const SizedBox(height: 8),
                Text(description,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      height: 1.45,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
