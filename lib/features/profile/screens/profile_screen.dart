import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../onboarding/providers/onboarding_provider.dart';
import '../../../core/services/local_storage_service.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Profile', style: AppTextStyles.displayLarge.copyWith(fontSize: 22)),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: AppSpacing.page,
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                const SizedBox(height: AppSpacing.xs),
                const _ProfileHeader(),
                const SizedBox(height: AppSpacing.md),
                const _BodyStatsGrid(),
                const SizedBox(height: AppSpacing.md),
                const _HealthMetricsCard(),
                const SizedBox(height: AppSpacing.md),
                _buildWeightProgressCard(),
                const SizedBox(height: AppSpacing.md),
                _buildDisclaimerCard(),
                const SizedBox(height: AppSpacing.lg),
                const _SettingsList(),
                const SizedBox(height: AppSpacing.xxl),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightProgressCard() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Kemajuan Berat Badan', style: AppTextStyles.h3),
          const SizedBox(height: AppSpacing.md),
          Container(
            height: 100, width: double.infinity,
            decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(AppRadius.md)),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.show_chart_rounded, size: 32, color: AppColors.lime),
                  const SizedBox(height: 8),
                  Text('Grafik riwayat berat badan segera hadir.', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                  const SizedBox(height: 4),
                  Text('Nanti kamu bisa melihat perubahan berat badan dari waktu ke waktu.', textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 10, color: AppColors.textTertiary)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimerCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: AppColors.warning, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'GiziGo membantu estimasi kesehatan umum dan bukan pengganti nasihat medis profesional.',
              style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Isolated Consumer Widgets for Optimized Rebuilds ──

class _ProfileHeader extends ConsumerWidget {
  const _ProfileHeader();

  String _goalLabel(FitnessGoal g) {
    switch (g) {
      case FitnessGoal.bulking: return 'Bulking (Weight Gain)';
      case FitnessGoal.cutting: return 'Cutting (Fat Loss)';
      case FitnessGoal.maintain: return 'Maintain Weight';
      case FitnessGoal.leanBody: return 'Lean Body';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userName = ref.watch(onboardingProvider.select((s) => s.userName));
    final email = ref.watch(onboardingProvider.select((s) => s.email));
    final goal = ref.watch(onboardingProvider.select((s) => s.goal));
    
    final initial = userName.isNotEmpty ? userName[0].toUpperCase() : 'U';
    final emailDisplay = email.isNotEmpty ? email : 'Belum diatur';
    final goalBadge = _goalLabel(goal);

    return AppCard(
      gradient: AppColors.softGreenGradient,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showComingSoonSheet(context,
              title: 'Foto Profil Segera Hadir',
              text: 'Nanti kamu bisa mengunggah foto profil dari galeri atau kamera.',
            ),
            child: Stack(
              children: [
                Container(
                  width: 72, height: 72,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.lime],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 12, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Center(
                    child: Text(initial, style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
                  ),
                ),
                Positioned(
                  bottom: 0, right: 0,
                  child: Container(
                    width: 24, height: 24,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1.5),
                    ),
                    child: const Icon(Icons.camera_alt_rounded, size: 12, color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userName, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
                const SizedBox(height: 2),
                Text(emailDisplay, style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(6)),
                  child: Text(goalBadge, style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primary)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BodyStatsGrid extends ConsumerWidget {
  const _BodyStatsGrid();

  Widget _statTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, fontSize: 10)),
          const SizedBox(height: 2),
          Text(value, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.primary)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = ref.watch(onboardingProvider.select((s) => s.height));
    final weight = ref.watch(onboardingProvider.select((s) => s.weight));
    final bmi = ref.watch(onboardingProvider.select((s) => s.bmi));
    final age = ref.watch(onboardingProvider.select((s) => s.age));

    return Row(
      children: [
        Expanded(child: _statTile(Icons.height_rounded, 'Tinggi', '${height.toInt()} cm')),
        const SizedBox(width: 8),
        Expanded(child: _statTile(Icons.monitor_weight_outlined, 'Berat', '${weight.toInt()} kg')),
        const SizedBox(width: 8),
        Expanded(child: _statTile(Icons.speed_rounded, 'BMI', bmi.toStringAsFixed(1))),
        const SizedBox(width: 8),
        Expanded(child: _statTile(Icons.cake_outlined, 'Umur', '$age thn')),
      ],
    );
  }
}

class _HealthMetricsCard extends ConsumerWidget {
  const _HealthMetricsCard();

  Widget _metricRow(String label, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary))),
        const SizedBox(width: 8),
        Text(val, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bmr = ref.watch(onboardingProvider.select((s) => s.bmr));
    final tdee = ref.watch(onboardingProvider.select((s) => s.tdee));
    final adjustedCalorieTarget = ref.watch(onboardingProvider.select((s) => s.adjustedCalorieTarget));
    final bmiCategoryIndonesian = ref.watch(onboardingProvider.select((s) => s.bmiCategoryIndonesian));

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.favorite_rounded, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
            Text('Kalkulasi Energi & Kesehatan', style: AppTextStyles.h3),
          ]),
          const SizedBox(height: AppSpacing.md),
          _metricRow('BMR (Basal Metabolic Rate)', '${bmr.toStringAsFixed(0)} kcal/hari'),
          const Divider(height: 16),
          _metricRow('TDEE (Daily Energy Burn)', '${tdee.toStringAsFixed(0)} kcal/hari'),
          const Divider(height: 16),
          _metricRow('Target Kalori Harian', '${adjustedCalorieTarget.toStringAsFixed(0)} kcal/hari'),
          const Divider(height: 16),
          _metricRow('Kondisi BMI', bmiCategoryIndonesian),
        ],
      ),
    );
  }
}

class _SettingsList extends ConsumerWidget {
  const _SettingsList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = [
      _SI(Icons.edit_rounded, 'Edit Profil', onTap: () => context.push('/profile/edit')),
      _SI(Icons.track_changes_rounded, 'Ubah Target Program', onTap: () => context.push('/goal-selection', extra: {'fromProfile': true})),
      _SI(Icons.notifications_none_rounded, 'Notifikasi', onTap: () => _showComingSoonSheet(context, title: 'Notifikasi Segera Hadir', text: 'Nanti kamu bisa mengatur pengingat makan, olahraga, minum air, dan challenge Migo di sini.')),
      _SI(Icons.info_outline_rounded, 'Disclaimer Medis', onTap: () => _showDisclaimerSheet(context)),
      _SI(Icons.bolt_rounded, 'Tentang GiziGo', onTap: () => _showAboutSheet(context)),
      _SI(Icons.delete_outline_rounded, 'Reset Data Lokal', color: AppColors.error, onTap: () => _showResetDialog(context, ref)),
      _SI(Icons.logout_rounded, 'Keluar Akun', color: AppColors.error, onTap: () => _showLogoutDialog(context, ref)),
    ];

    return Column(
      children: List.generate(items.length, (i) {
        final item = items[i];
        return Padding(
          padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : 8),
          child: AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            onTap: item.onTap,
            child: Row(
              children: [
                Icon(item.icon, color: item.color ?? AppColors.textPrimary, size: 22),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.title,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: item.color ?? AppColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ── File-Private Dialogs & Sheets ──

void _showComingSoonSheet(BuildContext context, {required String title, required String text}) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 24),
          const Icon(Icons.schedule_rounded, size: 48, color: AppColors.primary),
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          Text(text, textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity, height: 48,
            child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Mengerti')),
          ),
        ],
      ),
    ),
  );
}

void _showDisclaimerSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    isScrollControlled: true,
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 24),
          Row(children: [
            const Icon(Icons.medical_services_rounded, color: AppColors.primary, size: 24),
            const SizedBox(width: 10),
            Text('Disclaimer Medis', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 16),
          ...[
            'GiziGo memberikan estimasi kesehatan umum.',
            'Rekomendasi bukan pengganti nasihat medis profesional.',
            'Pengguna dengan kondisi kesehatan khusus disarankan berkonsultasi dengan dokter atau ahli gizi.',
            'GiziGo tidak mendukung body shaming, diet ekstrem, atau latihan berbahaya.',
          ].map((t) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.check_circle_rounded, size: 16, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(child: Text(t, style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppColors.textSecondary, height: 1.5))),
            ]),
          )),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity, height: 48,
            child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Mengerti')),
          ),
        ],
      ),
    ),
  );
}

void _showAboutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 24),
          Text('GiziGo', style: AppTextStyles.displayLarge.copyWith(fontSize: 32)),
          const SizedBox(height: 8),
          Text('v1.0.0', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: AppColors.textTertiary)),
          const SizedBox(height: 16),
          Text(
            'GiziGo membantu kamu mengelola kalori, latihan, dan kebiasaan sehat bersama Migo.',
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: AppColors.limeLight, borderRadius: BorderRadius.circular(8)),
            child: Text(
              '"Sehat jadi lebih menyenangkan, bertahap, dan personal."',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600, fontStyle: FontStyle.italic, color: AppColors.primary, height: 1.4),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity, height: 48,
            child: ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup')),
          ),
        ],
      ),
    ),
  );
}

void _showResetDialog(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text('Reset Data Lokal?', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
      content: Text(
        'Semua data lokal seperti profil, target, log makanan, latihan, XP Migo, dan progress akan dihapus dari perangkat ini.',
        style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
        TextButton(
          onPressed: () async {
            Navigator.pop(context);
            await LocalStorageService.clearAllData();
            ref.read(onboardingProvider.notifier).reset();
            if (context.mounted) context.go('/splash');
          },
          child: Text('Reset', style: TextStyle(color: AppColors.error)),
        ),
      ],
    ),
  );
}

void _showLogoutDialog(BuildContext context, WidgetRef ref) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text('Keluar Akun?', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
      content: Text(
        'Kamu bisa masuk kembali kapan saja.',
        style: GoogleFonts.plusJakartaSans(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
        TextButton(
          onPressed: () async {
            Navigator.pop(context);
            await LocalStorageService.clearLoginOnly();
            if (context.mounted) context.go('/login');
          },
          child: Text('Keluar', style: TextStyle(color: AppColors.error)),
        ),
      ],
    ),
  );
}

class _SI {
  final IconData icon;
  final String title;
  final Color? color;
  final VoidCallback? onTap;
  const _SI(this.icon, this.title, {this.color, this.onTap});
}
