import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/models/workout_plan.dart';
import '../../../migo/domain/models/boss_challenge.dart';
import '../providers/workout_session_provider.dart';
import '../widgets/workout_video_placeholder.dart';
import '../widgets/workout_timer_card.dart';
import '../widgets/exercise_progress_strip.dart';
import '../widgets/exercise_instruction_card.dart';
import '../widgets/workout_completion_sheet.dart';

class WorkoutSessionScreen extends ConsumerStatefulWidget {
  final WorkoutPlan workoutPlan;
  final BossChallenge? bossChallenge;

  const WorkoutSessionScreen({
    super.key,
    required this.workoutPlan,
    this.bossChallenge,
  });

  @override
  ConsumerState<WorkoutSessionScreen> createState() => _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState extends ConsumerState<WorkoutSessionScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize session state after the first frame to respect Flutter lifecycle rules
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(workoutSessionProvider.notifier).startSession(widget.workoutPlan, widget.bossChallenge);
    });
  }

  void _showExitConfirmation(BuildContext context) {
    // Pause timer while modal is open
    ref.read(workoutSessionProvider.notifier).pauseTimer();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Akhiri Latihan?',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        content: Text(
          'Progres latihanmu saat ini tidak akan disimpan. Kamu yakin ingin keluar?',
          style: GoogleFonts.plusJakartaSans(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(workoutSessionProvider.notifier).startTimer(); // Resume timer
            },
            child: Text(
              'Lanjutkan',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx); // Close dialog
              context.pop(); // Leave session screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(
              'Ya, Keluar',
              style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsSheet(BuildContext context, int currentSets, int currentReps, int currentRest, String currentMode) {
    int localSets = currentSets;
    int localReps = currentReps;
    int localRest = currentRest;
    String localMode = currentMode;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                  const SizedBox(height: 16),
                  Text(
                    'Pengaturan Latihan',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Sets Adjuster
                  _buildAdjusterRow(
                    label: 'Jumlah Set',
                    value: '$localSets',
                    onMinus: () {
                      if (localSets > 1) {
                        setModalState(() => localSets--);
                      }
                    },
                    onPlus: () {
                      if (localSets < 10) {
                        setModalState(() => localSets++);
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Reps Adjuster
                  _buildAdjusterRow(
                    label: 'Target Repetisi',
                    value: '$localReps',
                    onMinus: () {
                      if (localReps > 1) {
                        setModalState(() => localReps--);
                      }
                    },
                    onPlus: () {
                      if (localReps < 50) {
                        setModalState(() => localReps++);
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Rest Adjuster
                  _buildAdjusterRow(
                    label: 'Durasi Istirahat',
                    value: '$localRest dtk',
                    onMinus: () {
                      if (localRest > 15) {
                        setModalState(() => localRest -= 15);
                      }
                    },
                    onPlus: () {
                      if (localRest < 300) {
                        setModalState(() => localRest += 15);
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Timer Mode Selection
                  Text(
                    'Mode Timer',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Stopwatch'),
                          selected: localMode == 'stopwatch',
                          onSelected: (selected) {
                            if (selected) {
                              setModalState(() => localMode = 'stopwatch');
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Countdown'),
                          selected: localMode == 'countdown',
                          onSelected: (selected) {
                            if (selected) {
                              setModalState(() => localMode = 'countdown');
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        ref.read(workoutSessionProvider.notifier).adjustSettings(
                              sets: localSets,
                              reps: localReps,
                              rest: localRest,
                              timerMode: localMode,
                            );
                        Navigator.pop(ctx);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Simpan Perubahan',
                        style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAdjusterRow({
    required String label,
    required String value,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: onMinus,
              icon: const Icon(Icons.remove_circle_outline_rounded, color: AppColors.textSecondary),
            ),
            Container(
              constraints: const BoxConstraints(minWidth: 60),
              alignment: Alignment.center,
              child: Text(
                value,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
            IconButton(
              onPressed: onPlus,
              icon: const Icon(Icons.add_circle_outline_rounded, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  void _triggerCompletionSheet(double caloriesBurned, int xpReward, String? badgeName) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return WorkoutCompletionSheet(
          caloriesBurned: caloriesBurned,
          xpReward: xpReward,
          badgeName: badgeName,
          onDismiss: () {
            Navigator.pop(ctx); // Close completion sheet
            context.pop(); // Leave Workout Session screen
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Watch for completed state to trigger sheet once
    ref.listen<bool>(
      workoutSessionProvider.select((s) => s.isCompleted),
      (previous, next) {
        if (next && (previous == null || !previous)) {
          final plan = ref.read(workoutSessionProvider).workoutPlan;
          if (plan != null) {
            final calories = plan.estimatedCaloriesBurned;
            final xp = widget.bossChallenge?.xpReward ?? 30;
            final badge = widget.bossChallenge?.badgeReward;
            _triggerCompletionSheet(calories, xp, badge);
          }
        }
      },
    );

    final plan = widget.workoutPlan;
    final exercises = plan.exercises;

    // Fallback UI if exercises list is empty
    if (exercises.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.fitness_center_rounded, size: 64, color: AppColors.textTertiary),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada latihan di program ini.',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        'Kembali ke Training',
                        style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _showExitConfirmation(context);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                children: [
                  _WorkoutSessionAppBar(
                    planTitle: plan.title,
                    totalExercises: exercises.length,
                    onBackTap: () => _showExitConfirmation(context),
                    onSettingsTap: () {
                      final session = ref.read(workoutSessionProvider);
                      _showSettingsSheet(
                        context,
                        session.setsPerExercise == 0 ? (exercises.isNotEmpty ? exercises.first.sets : 3) : session.setsPerExercise,
                        session.repsPerSet == 0 ? (exercises.isNotEmpty ? exercises.first.reps : 12) : session.repsPerSet,
                        session.restSeconds == 0 ? (exercises.isNotEmpty ? exercises.first.restSeconds : 60) : session.restSeconds,
                        session.timerMode,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  RepaintBoundary(
                    child: _WorkoutVideoArea(fallbackPlan: plan),
                  ),
                  const SizedBox(height: 16),
                  RepaintBoundary(
                    child: _WorkoutExerciseDetails(fallbackPlan: plan),
                  ),
                  const SizedBox(height: 16),
                  RepaintBoundary(
                    child: _WorkoutTimerArea(fallbackPlan: plan),
                  ),
                  const SizedBox(height: 16),
                  const _WorkoutSetControls(),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 96,
                    child: RepaintBoundary(
                      child: _WorkoutProgressArea(fallbackPlan: plan),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _WorkoutActionButtons(
                    onEndWorkout: () => _showExitConfirmation(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkoutSessionAppBar extends ConsumerWidget {
  final String planTitle;
  final int totalExercises;
  final VoidCallback onSettingsTap;
  final VoidCallback onBackTap;

  const _WorkoutSessionAppBar({
    required this.planTitle,
    required this.totalExercises,
    required this.onSettingsTap,
    required this.onBackTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentExerciseIndex = ref.watch(workoutSessionProvider.select((s) => s.currentExerciseIndex));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
            onPressed: onBackTap,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  planTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Latihan ${currentExerciseIndex + 1} dari $totalExercises',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary),
            onPressed: onSettingsTap,
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

class _WorkoutVideoArea extends ConsumerWidget {
  final WorkoutPlan fallbackPlan;
  const _WorkoutVideoArea({required this.fallbackPlan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exerciseName = ref.watch(workoutSessionProvider.select((s) {
      final plan = s.workoutPlan ?? fallbackPlan;
      if (plan.exercises.isEmpty) return '';
      final idx = s.currentExerciseIndex;
      if (idx < 0 || idx >= plan.exercises.length) return '';
      return plan.exercises[idx].name;
    }));

    return WorkoutVideoPlaceholder(exerciseName: exerciseName);
  }
}

class _WorkoutExerciseDetails extends ConsumerWidget {
  final WorkoutPlan fallbackPlan;
  const _WorkoutExerciseDetails({required this.fallbackPlan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentEx = ref.watch(workoutSessionProvider.select((s) {
      final plan = s.workoutPlan ?? fallbackPlan;
      if (plan.exercises.isEmpty) return null;
      final idx = s.currentExerciseIndex;
      if (idx < 0 || idx >= plan.exercises.length) return null;
      return plan.exercises[idx];
    }));

    final currentSet = ref.watch(workoutSessionProvider.select((s) => s.workoutPlan == null ? 1 : s.currentSet));
    final totalSets = ref.watch(workoutSessionProvider.select((s) => s.workoutPlan == null ? (fallbackPlan.exercises.isNotEmpty ? fallbackPlan.exercises.first.sets : 0) : s.setsPerExercise));
    final targetReps = ref.watch(workoutSessionProvider.select((s) => s.workoutPlan == null ? (fallbackPlan.exercises.isNotEmpty ? fallbackPlan.exercises.first.reps : 0) : s.repsPerSet));

    if (currentEx == null) return const SizedBox.shrink();

    return ExerciseInstructionCard(
      exercise: currentEx,
      currentSet: currentSet,
      totalSets: totalSets,
      targetReps: targetReps,
    );
  }
}

class _WorkoutTimerArea extends ConsumerWidget {
  final WorkoutPlan fallbackPlan;
  const _WorkoutTimerArea({required this.fallbackPlan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isResting = ref.watch(workoutSessionProvider.select((s) => s.isResting));
    final elapsedSeconds = ref.watch(workoutSessionProvider.select((s) => s.elapsedSeconds));
    final restRemainingSeconds = ref.watch(workoutSessionProvider.select((s) => s.workoutPlan == null ? (fallbackPlan.exercises.isNotEmpty ? fallbackPlan.exercises.first.restSeconds : 0) : s.restRemainingSeconds));

    return WorkoutTimerCard(
      isResting: isResting,
      elapsedSeconds: elapsedSeconds,
      restRemainingSeconds: restRemainingSeconds,
    );
  }
}

class _WorkoutSetControls extends ConsumerWidget {
  const _WorkoutSetControls();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRunning = ref.watch(workoutSessionProvider.select((s) => s.isRunning));
    final isResting = ref.watch(workoutSessionProvider.select((s) => s.isResting));
    final hasStarted = ref.watch(workoutSessionProvider.select((s) => s.elapsedSeconds > 0));

    final notifier = ref.read(workoutSessionProvider.notifier);

    // Play/Pause button label
    final String playPauseLabel;
    if (!isRunning && !hasStarted) {
      playPauseLabel = 'Mulai';
    } else if (isRunning) {
      playPauseLabel = 'Pause';
    } else {
      playPauseLabel = 'Lanjutkan';
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Start / Pause / Resume Button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              if (isRunning) {
                notifier.pauseTimer();
              } else {
                notifier.startTimer();
              }
            },
            icon: Icon(
              isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: Colors.white,
            ),
            label: Text(playPauseLabel),
            style: ElevatedButton.styleFrom(
              backgroundColor: isRunning ? AppColors.textSecondary : AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 2,
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Selesai Set or Lewati Istirahat
        Expanded(
          child: isResting
              ? ElevatedButton.icon(
                  onPressed: notifier.skipRest,
                  icon: const Icon(Icons.skip_next_rounded),
                  label: const Text('Lewati Istirahat'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.limeLight,
                    foregroundColor: AppColors.primaryDark,
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                )
              : ElevatedButton.icon(
                  onPressed: notifier.finishSet,
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('Selesai Set'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 48),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                  ),
                ),
        ),
      ],
    );
  }
}

class _WorkoutProgressArea extends ConsumerWidget {
  final WorkoutPlan fallbackPlan;
  const _WorkoutProgressArea({required this.fallbackPlan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercises = ref.watch(workoutSessionProvider.select((s) => s.workoutPlan?.exercises ?? fallbackPlan.exercises));
    final currentIndex = ref.watch(workoutSessionProvider.select((s) => s.currentExerciseIndex));
    final completedIds = ref.watch(workoutSessionProvider.select((s) => s.completedExerciseIds));

    return ExerciseProgressStrip(
      exercises: exercises,
      currentIndex: currentIndex,
      completedIds: completedIds,
    );
  }
}

class _WorkoutActionButtons extends ConsumerWidget {
  final VoidCallback onEndWorkout;

  const _WorkoutActionButtons({required this.onEndWorkout});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: GestureDetector(
        onTap: onEndWorkout,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cancel_rounded,
              color: AppColors.error,
              size: 18,
            ),
            const SizedBox(width: 6),
            Text(
              'Akhiri Latihan',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
