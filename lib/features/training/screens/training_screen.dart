import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../onboarding/providers/onboarding_provider.dart';
import '../presentation/providers/training_provider.dart';
import '../presentation/widgets/training_header.dart';
import '../presentation/widgets/migo_coach_card.dart';
import '../presentation/widgets/today_workout_card.dart';
import '../presentation/widgets/weekly_split_card.dart';
import '../presentation/widgets/focus_muscle_selector.dart';
import '../presentation/widgets/custom_schedule_card.dart';
import '../presentation/widgets/workout_library_section.dart';
import '../../migo/domain/models/boss_challenge.dart';
import '../../migo/domain/services/boss_challenge_service.dart';
import '../../migo/presentation/providers/migo_provider.dart';
import '../domain/models/workout_plan.dart';
import '../domain/models/workout_difficulty.dart';
import '../domain/models/muscle_focus.dart';

class TrainingScreen extends ConsumerStatefulWidget {
  const TrainingScreen({super.key});

  @override
  ConsumerState<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends ConsumerState<TrainingScreen> {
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
                                Expanded(
                                  child: Text(
                                    '${index + 1}. ${ex.name}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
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

  int _getSessionsPerWeek(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.bulking:
        return 4;
      case FitnessGoal.cutting:
      case FitnessGoal.leanBody:
        return 5;
      case FitnessGoal.maintain:
        return 3;
    }
  }

  String _getWeeklyFocus(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.bulking:
        return 'Kekuatan & Massa Otot';
      case FitnessGoal.cutting:
        return 'Defisit Lemak & Cardio';
      case FitnessGoal.maintain:
        return 'Kebugaran & Mobilitas';
      case FitnessGoal.leanBody:
        return 'Definisi Otot & Core';
    }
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
    final trainingState = ref.watch(trainingProvider);
    final migoState = ref.watch(migoProvider);

    final sessionsPerWeek = _getSessionsPerWeek(onboardingState.goal);
    final weeklyFocus = _getWeeklyFocus(onboardingState.goal);

    // Determine if we have an active boss challenge
    final currentDay = onboardingState.challengeDay;
    final activeChallenge = BossChallengeService.getChallengeForDay(currentDay);
    final isChallengeCompleted = migoState.completedMilestones.contains(currentDay);
    final showBossChallengeCard = activeChallenge != null && !isChallengeCompleted;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate.fixed([
                  // 1. Header Section
                  const TrainingHeader(),
                  const SizedBox(height: 24),

                  // 2. Migo Coach Recommendation Card
                  MigoCoachCard(
                    coachInsight: trainingState.coachInsight,
                    workoutType: trainingState.todayPlan.title,
                    difficulty: trainingState.todayPlan.difficulty,
                    sessionsPerWeek: sessionsPerWeek,
                    weeklyFocus: weeklyFocus,
                  ),
                  const SizedBox(height: 24),

                  // Boss Challenge Card (Inserted right above Today's Workout Card)
                  if (showBossChallengeCard) ...[
                    _buildBossChallengeCard(context, activeChallenge),
                    const SizedBox(height: 24),
                  ],

                  // 3. Today's Workout Card
                  TodayWorkoutCard(
                    plan: trainingState.todayPlan,
                  ),
                  const SizedBox(height: 24),

                  // 4. Weekly Training Split Section
                  WeeklySplitCard(weeklySplit: trainingState.weeklySplit),
                  const SizedBox(height: 24),

                  // 5. Focus Muscle Selector (updates the libraries)
                  FocusMuscleSelector(
                    selectedFocus: trainingState.selectedFocusMuscle,
                    onFocusChanged: (focus) {
                      ref.read(trainingProvider.notifier).selectFocusMuscle(focus);
                    },
                  ),
                  const SizedBox(height: 24),

                  // 6. Custom Schedule Card
                  CustomScheduleCard(
                    schedules: trainingState.customSchedules,
                    onCreateSchedule: () {
                      context.push('/training/create-schedule');
                    },
                    onDeleteSchedule: (id) {
                      ref.read(trainingProvider.notifier).deleteCustomSchedule(id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Jadwal berhasil dihapus.'),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: AppColors.textSecondary,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                ]),
              ),
            ),

            // 7. Workout Library Section (rendered as a Sliver)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: WorkoutLibrarySection(
                exercises: trainingState.workoutLibrary,
                selectedFocus: trainingState.selectedFocusMuscle,
              ),
            ),

            // 8. Safety Note Card
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              sliver: SliverToBoxAdapter(
                child: AppCard(
                  color: Colors.amber[50] ?? const Color(0xFFFFFBEB),
                  border: Border.all(color: Colors.amber[200] ?? const Color(0xFFFDE68A)),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: Colors.amber,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Mulai perlahan, berhenti jika merasa nyeri, dan sesuaikan intensitas dengan kemampuan tubuhmu.',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.amber[900] ?? const Color(0xFF78350F),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
