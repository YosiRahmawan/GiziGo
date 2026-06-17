import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_asset_image.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../onboarding/providers/onboarding_provider.dart';
import '../../training/domain/models/workout_plan.dart';
import '../../training/domain/models/workout_difficulty.dart';
import '../../training/domain/models/muscle_focus.dart';
import '../domain/models/boss_challenge.dart';
import '../domain/services/boss_challenge_service.dart';
import '../presentation/providers/migo_provider.dart';

class MigoScreen extends ConsumerStatefulWidget {
  const MigoScreen({super.key});

  @override
  ConsumerState<MigoScreen> createState() => _MigoScreenState();
}

class _MigoScreenState extends ConsumerState<MigoScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _checkAndShowBossChallengePopup();
      }
    });
  }

  void _checkAndShowBossChallengePopup() {
    final onboardingState = ref.read(onboardingProvider);
    final migoState = ref.read(migoProvider);
    
    final currentDay = onboardingState.challengeDay;
    if (currentDay <= 0) return; // Constraint 7: Safe if invalid day

    final isCompleted = migoState.completedMilestones.contains(currentDay);
    final challenge = BossChallengeService.getChallengeForDay(currentDay);

    if (challenge != null && !isCompleted && !migoState.isPopupDismissed) {
      _showUnlockBottomSheet(context, challenge);
    }
  }

  void _showUnlockBottomSheet(BuildContext context, BossChallenge challenge) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: AppColors.limeLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: AppColors.limeDark,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Boss Challenge Terbuka!',
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Migo punya tantangan khusus untukmu di Hari ${challenge.milestoneDay}. Selesaikan latihan "${challenge.title}" ini untuk membuka reward spesial dan mempercepat evolusi Migo!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          ref.read(migoProvider.notifier).dismissPopupForSession();
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        child: Text(
                          'Nanti Dulu',
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showChallengeDetailSheet(context, challenge);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Mulai Tantangan',
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showChallengeDetailSheet(BuildContext context, BossChallenge challenge) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.85,
          ),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    const Icon(Icons.workspace_premium_rounded, color: AppColors.limeDark, size: 28),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        challenge.title,
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  challenge.description,
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _DetailStatBadge(
                      icon: Icons.timer_outlined,
                      value: '${challenge.durationMinutes} mnt',
                      label: 'Durasi',
                    ),
                    const SizedBox(width: 12),
                    _DetailStatBadge(
                      icon: Icons.local_fire_department_rounded,
                      value: '${challenge.estimatedCaloriesBurned.toInt()} kcal',
                      label: 'Burn',
                      iconColor: AppColors.error,
                    ),
                    const SizedBox(width: 12),
                    _DetailStatBadge(
                      icon: Icons.flash_on_rounded,
                      value: '+${challenge.xpReward} XP',
                      label: 'Reward',
                      iconColor: Colors.orange,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Daftar Gerakan (${challenge.exercises.length} latihan):',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.separated(
                    itemCount: challenge.exercises.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final ex = challenge.exercises[index];
                      return AppCard(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${index + 1}. ${ex.name}',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${ex.durationMinutes} mnt',
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ...ex.instructions.map((inst) => Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('• ', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                                  Expanded(
                                    child: Text(
                                      inst,
                                      style: AppTextStyles.bodySmall.copyWith(fontSize: 12, height: 1.3),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                AppButton.primary(
                  text: 'Mulai Tantangan Sekarang',
                  onPressed: () {
                    Navigator.pop(context);
                    final workoutPlan = WorkoutPlan(
                      id: challenge.id,
                      title: challenge.title,
                      description: challenge.description,
                      goalType: FitnessGoal.maintain,
                      difficulty: WorkoutDifficulty.menengah,
                      focus: MuscleFocus.fullBody,
                      durationMinutes: challenge.durationMinutes,
                      estimatedCaloriesBurned: challenge.estimatedCaloriesBurned,
                      exercises: challenge.exercises,
                      reason: 'Weekly Boss Challenge Milestone',
                    );
                    context.push(
                      '/training/session',
                      extra: {
                        'workoutPlan': workoutPlan,
                        'bossChallenge': challenge,
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget _buildBossChallengeCard(BuildContext context, BossChallenge challenge) {
    return AppCard(
      padding: const EdgeInsets.all(20),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF3F6212), // Dark Lime
          Color(0xFF65A30D), // Bright Lime
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      'BOSS MISSION',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 9,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.flash_on_rounded, color: Colors.orangeAccent, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '+${challenge.xpReward} XP',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            challenge.title,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            challenge.description,
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white70,
              fontSize: 12,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildMiniCardStat(Icons.timer_outlined, '${challenge.durationMinutes} mnt'),
              const SizedBox(width: 10),
              _buildMiniCardStat(Icons.local_fire_department_rounded, '${challenge.estimatedCaloriesBurned.toInt()} kcal'),
              const SizedBox(width: 10),
              _buildMiniCardStat(Icons.fitness_center_rounded, challenge.focus),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () => _showChallengeDetailSheet(context, challenge),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primaryDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                'Mulai Boss Challenge',
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniCardStat(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final migoState = ref.watch(migoProvider);
    final stages = ['Seed', 'Sprout', 'Guardian', 'Champion', 'Legend'];
    
    final int currentStageIndex = stages.indexOf(migoState.stage).clamp(0, stages.length - 1);
    
    final challengeProgress = (onboardingState.challengeDay / 60.0).clamp(0.0, 1.0);
    final challengeProgressPercent = (challengeProgress * 100).toInt();

    // Determine if we have an active boss challenge
    final currentDay = onboardingState.challengeDay;
    final activeChallenge = BossChallengeService.getChallengeForDay(currentDay);
    final isChallengeCompleted = migoState.completedMilestones.contains(currentDay);
    final showBossChallengeCard = activeChallenge != null && !isChallengeCompleted;

    // Badges: default ones + dynamically unlocked Weekly Boss badges
    final badges = [
      _BadgeData(
        title: '7 Days Streak',
        desc: 'Konsisten seminggu',
        icon: Icons.local_fire_department_rounded,
        unlocked: onboardingState.currentStreak >= 7,
        rewardText: '+50 XP',
      ),
      _BadgeData(
        title: 'First Workout',
        desc: 'Latihan pertama',
        icon: Icons.fitness_center_rounded,
        unlocked: true,
        rewardText: '+30 XP',
      ),
      _BadgeData(
        title: 'Calorie Master',
        desc: 'Target kalori pas',
        icon: Icons.track_changes_rounded,
        unlocked: false,
        rewardText: '+100 XP',
      ),
      _BadgeData(
        title: 'Migo Growth',
        desc: 'Migo evolusi ke Sprout',
        icon: Icons.eco_rounded,
        unlocked: currentStageIndex >= 1,
        rewardText: '+150 XP',
      ),
      ...migoState.unlockedBadges.map((badgeName) => _BadgeData(
        title: badgeName,
        desc: 'Selesaikan tantangan Boss',
        icon: Icons.workspace_premium_rounded,
        unlocked: true,
        rewardText: 'Unlocked',
      )),
    ];

    // Daily Missions completion state
    final todayStr = DateTime.now().toIso8601String().substring(0, 10);
    final completedMissionsToday = migoState.completedDailyMissions
        .where((m) => m.startsWith('$todayStr:'))
        .map((m) => m.substring(todayStr.length + 1))
        .toList();

    final bool isFoodCompleted = completedMissionsToday.contains('log_makanan');
    final bool isWorkoutCompleted = completedMissionsToday.contains('selesaikan_workout');
    final bool isWaterCompleted = completedMissionsToday.contains('minum_air');
    final bool isCheckinCompleted = completedMissionsToday.contains('checkin_harian');

    int completedMissionsCount = 0;
    if (isFoodCompleted) completedMissionsCount++;
    if (isWorkoutCompleted) completedMissionsCount++;
    if (isWaterCompleted) completedMissionsCount++;
    if (isCheckinCompleted) completedMissionsCount++;

    // Dynamic next evolution text helper
    String nextStage = 'Guardian';
    if (migoState.stage == 'Seed') {
      nextStage = 'Sprout';
    } else if (migoState.stage == 'Sprout') {
      nextStage = 'Guardian';
    } else if (migoState.stage == 'Guardian') {
      nextStage = 'Champion';
    } else if (migoState.stage == 'Champion') {
      nextStage = 'Legend';
    } else {
      nextStage = 'Legend';
    }

    final remainingXp = (1000 - migoState.xp).clamp(0, 1000);
    final nextEvolutionText = migoState.stage == 'Legend' 
        ? 'Migo telah mencapai evolusi tertinggi!' 
        : '$remainingXp XP lagi menuju $nextStage';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Migo',
          style: AppTextStyles.displayLarge.copyWith(fontSize: 22),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: AppSpacing.page,
            sliver: SliverList(
              delegate: SliverChildListDelegate.fixed([
                const SizedBox(height: AppSpacing.xs),

                Text('Teman sehatmu setiap hari', style: AppTextStyles.h1),
                const SizedBox(height: AppSpacing.lg),

                // 1. Migo Character Card with Speech Bubble
                AppCard(
                  gradient: AppColors.softGreenGradient,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryDark.withValues(alpha: 0.08),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(12),
                            child: AppAssetImage(
                              assetPath: AppAssets.getMigoImage(migoState.level),
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Migo',
                                  style: GoogleFonts.outfit(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    'Level ${migoState.level} (${migoState.stage})',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.sentiment_satisfied_alt_rounded,
                                      color: AppColors.success,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Mood: ${migoState.mood}',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          '“Aku senang kamu konsisten hari ini. Yuk lanjutkan misi sehat kecil berikutnya.”',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            color: AppColors.primaryDark,
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                // 2. XP Progress & Evolution Stages
                AppCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progres XP',
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '${migoState.xp} / 1000 XP',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: LinearProgressIndicator(
                          value: (migoState.xp / 1000.0).clamp(0.0, 1.0),
                          minHeight: 10,
                          backgroundColor: AppColors.border,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        nextEvolutionText,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Custom Stepper/Timeline for Evolution Stages
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            left: 20,
                            right: 20,
                            child: Container(
                              height: 3,
                              decoration: BoxDecoration(
                                color: AppColors.border,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 20,
                            width: (MediaQuery.of(context).size.width - 80) * 
                                (currentStageIndex / (stages.length - 1)),
                            child: Container(
                              height: 3,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(stages.length, (idx) {
                              final isCurrent = idx == currentStageIndex;
                              final isPast = idx < currentStageIndex;
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: isCurrent ? 20 : 14,
                                    height: isCurrent ? 20 : 14,
                                    decoration: BoxDecoration(
                                      color: isCurrent 
                                          ? AppColors.primary 
                                          : (isPast ? AppColors.primary : Colors.white),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isCurrent || isPast 
                                            ? AppColors.primary 
                                            : AppColors.border,
                                        width: 3,
                                      ),
                                      boxShadow: isCurrent 
                                          ? [
                                              BoxShadow(
                                                color: AppColors.primary.withValues(alpha: 0.4),
                                                blurRadius: 8,
                                                spreadRadius: 2,
                                              )
                                            ]
                                          : null,
                                    ),
                                    child: isPast && !isCurrent
                                        ? const Icon(Icons.check, size: 8, color: Colors.white)
                                        : null,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    stages[idx],
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 10,
                                      fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                                      color: isCurrent 
                                          ? AppColors.primary 
                                          : (isPast ? AppColors.textPrimary : AppColors.textTertiary),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
            const SizedBox(height: AppSpacing.md),

            // 3. Streak and Freeze Card
            AppCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              color: Color(0xFFF97316),
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Streak Harian',
                              style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '${onboardingState.currentStreak}',
                              style: GoogleFonts.outfit(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFFF97316),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'hari',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 40, color: AppColors.border),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.emoji_events_rounded,
                              color: Colors.amber,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Rekor Terbaik',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '${onboardingState.longestStreak}',
                              style: GoogleFonts.outfit(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'hari',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.info.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.ac_unit_rounded,
                          color: AppColors.info,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '1 Tersedia',
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.info,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // 4. Weekly Boss Challenge Card (If Available)
            if (showBossChallengeCard) ...[
              _buildBossChallengeCard(context, activeChallenge),
              const SizedBox(height: AppSpacing.md),
            ],

            // 5. Daily Missions ("Misi Hari Ini")
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Misi Hari Ini',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          '$completedMissionsCount dari 4 selesai',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildMissionRow(
                    title: 'Log makanan hari ini',
                    missionId: 'log_makanan',
                    xpReward: 15,
                    icon: Icons.restaurant_rounded,
                    isCompleted: isFoodCompleted,
                    context: context,
                  ),
                  _buildMissionRow(
                    title: 'Selesaikan workout',
                    missionId: 'selesaikan_workout',
                    xpReward: 30,
                    icon: Icons.fitness_center_rounded,
                    isCompleted: isWorkoutCompleted,
                    context: context,
                  ),
                  _buildMissionRow(
                    title: 'Minum air 2L',
                    missionId: 'minum_air',
                    xpReward: 10,
                    icon: Icons.water_drop_rounded,
                    isCompleted: isWaterCompleted,
                    context: context,
                  ),
                  _buildMissionRow(
                    title: 'Check-in harian',
                    missionId: 'checkin_harian',
                    xpReward: 10,
                    icon: Icons.check_circle_rounded,
                    isCompleted: isCheckinCompleted,
                    context: context,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // 6. 60-Days Challenge Milestone
            AppCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '60-Days Challenge',
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Hari ${onboardingState.challengeDay} / 60 ($challengeProgressPercent%)',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: LinearProgressIndicator(
                      value: challengeProgress,
                      minHeight: 8,
                      backgroundColor: AppColors.border,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Selesaikan milestone harian untuk mempercepat evolusi Migo dan memupuk kebiasaan sehat barumu.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // 7. Achievements Grid Header
            Text(
              'Penghargaan Migo',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
              ]),
            ),
          ),

          // 8. Achievements Grid (SliverGrid)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.35,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final b = badges[index];
                  return _buildAchievementCard(
                    title: b.title,
                    desc: b.desc,
                    icon: b.icon,
                    unlocked: b.unlocked,
                    rewardText: b.rewardText,
                  );
                },
                childCount: badges.length,
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: AppSpacing.xl),
          ),
        ],
      ),
    );
  }

  Widget _buildMissionRow({
    required String title,
    required String missionId,
    required int xpReward,
    required IconData icon,
    required bool isCompleted,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isCompleted ? AppColors.limeLight.withValues(alpha: 0.2) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted ? AppColors.lime.withValues(alpha: 0.4) : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: isCompleted
                ? null
                : () {
                    ref.read(migoProvider.notifier).completeDailyMission(missionId, xpReward);
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('🎉 Misi selesai! Migo mendapat +$xpReward XP!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: AppColors.primary,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted ? AppColors.primary : AppColors.textSecondary,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            icon,
            color: isCompleted ? AppColors.primary : AppColors.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: isCompleted ? FontWeight.bold : FontWeight.w500,
                color: isCompleted ? AppColors.textSecondary : AppColors.textPrimary,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isCompleted ? AppColors.primary.withValues(alpha: 0.1) : AppColors.border.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '+$xpReward XP',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isCompleted ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard({
    required String title,
    required String desc,
    required IconData icon,
    required bool unlocked,
    required String rewardText,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: unlocked ? Colors.white : AppColors.background.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: unlocked ? AppColors.border : AppColors.border.withValues(alpha: 0.5),
        ),
        boxShadow: unlocked
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: unlocked 
                      ? AppColors.primary.withValues(alpha: 0.1) 
                      : AppColors.border.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: unlocked ? AppColors.primary : AppColors.textTertiary,
                  size: 18,
                ),
              ),
              if (!unlocked)
                const Icon(
                  Icons.lock_rounded,
                  color: AppColors.textTertiary,
                  size: 14,
                )
              else
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                  size: 14,
                ),
            ],
          ),
          const SizedBox(height: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: unlocked ? AppColors.textPrimary : AppColors.textTertiary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 9,
                  color: AppColors.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: unlocked 
                  ? AppColors.primary.withValues(alpha: 0.08) 
                  : AppColors.border.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              rewardText,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                color: unlocked ? AppColors.primary : AppColors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeData {
  final String title;
  final String desc;
  final IconData icon;
  final bool unlocked;
  final String rewardText;

  const _BadgeData({
    required this.title,
    required this.desc,
    required this.icon,
    required this.unlocked,
    required this.rewardText,
  });
}

class _DetailStatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color? iconColor;

  const _DetailStatBadge({
    required this.icon,
    required this.value,
    required this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: iconColor ?? AppColors.primary),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(fontSize: 9),
              textAlign: TextAlign.center,
            ),
            Text(
              value,
              style: AppTextStyles.caption.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                fontSize: 11,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
