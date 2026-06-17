import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/models/custom_workout_schedule.dart';
import '../../domain/models/muscle_focus.dart';
import '../../domain/models/workout_difficulty.dart';
import '../../domain/models/workout_exercise.dart';
import '../providers/training_provider.dart';

class CreateWorkoutScheduleScreen extends ConsumerStatefulWidget {
  const CreateWorkoutScheduleScreen({super.key});

  @override
  ConsumerState<CreateWorkoutScheduleScreen> createState() => _CreateWorkoutScheduleScreenState();
}

class _CreateWorkoutScheduleScreenState extends ConsumerState<CreateWorkoutScheduleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  String _selectedDay = 'Senin';
  MuscleFocus _selectedFocus = MuscleFocus.fullBody;
  WorkoutDifficulty _selectedDifficulty = WorkoutDifficulty.pemula;

  final Set<String> _selectedExerciseIds = {};
  int _totalDuration = 0;

  final List<String> _daysOfWeek = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _onExerciseToggled(String id, int duration, bool isChecked) {
    setState(() {
      if (isChecked) {
        _selectedExerciseIds.add(id);
        _totalDuration += duration;
      } else {
        _selectedExerciseIds.remove(id);
        _totalDuration -= duration;
      }
    });
  }

  void _onFocusChanged(MuscleFocus? focus) {
    if (focus == null) return;
    setState(() {
      _selectedFocus = focus;
      // Clear exercises since focus changed
      _selectedExerciseIds.clear();
      _totalDuration = 0;

      // Update default title if empty or matches previous default
      _updateDefaultTitle();
    });
  }

  void _onDayChanged(String day) {
    setState(() {
      _selectedDay = day;
      _updateDefaultTitle();
    });
  }

  void _updateDefaultTitle() {
    _titleController.text = 'Latihan ${_selectedFocus.displayName} $_selectedDay';
  }

  @override
  void initState() {
    super.initState();
    _updateDefaultTitle();
  }

  @override
  Widget build(BuildContext context) {
    // Get exercises filtered by selected focus muscle
    final availableExercises = _selectedFocus == MuscleFocus.fullBody
        ? WorkoutExercise.presets
        : WorkoutExercise.presets.where((e) => e.muscleFocus == _selectedFocus).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Buat Jadwal Latihan',
          style: AppTextStyles.h2.copyWith(fontSize: 18),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: AppSpacing.page,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Day of Week Selector
                      Text('Pilih Hari', style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 44,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _daysOfWeek.length,
                          separatorBuilder: (context, index) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final day = _daysOfWeek[index];
                            final isSelected = _selectedDay == day;
                            return ChoiceChip(
                              label: Text(
                                day,
                                style: AppTextStyles.caption.copyWith(
                                  color: isSelected ? Colors.white : AppColors.textPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              selected: isSelected,
                              onSelected: (_) => _onDayChanged(day),
                              selectedColor: AppColors.primary,
                              backgroundColor: AppColors.surface,
                              checkmarkColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100),
                                side: BorderSide(
                                  color: isSelected ? AppColors.primary : AppColors.border,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 2. Title Input
                      AppTextField(
                        label: 'Nama Jadwal',
                        controller: _titleController,
                        hint: 'Contoh: Latihan Dada Hari Senin',
                        validator: (val) {
                          if (val == null || val.trim().isEmpty) {
                            return 'Nama jadwal tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // 3. Focus Muscle Selector (Dropdown for cleaner UI)
                      Text('Fokus Otot', style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<MuscleFocus>(
                        initialValue: _selectedFocus,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.surface,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                        ),
                        onChanged: _onFocusChanged,
                        items: MuscleFocus.values.map((focus) {
                          return DropdownMenuItem(
                            value: focus,
                            child: Text(focus.displayName, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),

                      // 4. Difficulty Selector (Dropdown)
                      Text('Tingkat Kesulitan', style: AppTextStyles.label),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<WorkoutDifficulty>(
                        initialValue: _selectedDifficulty,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.surface,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                        ),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _selectedDifficulty = val;
                            });
                          }
                        },
                        items: WorkoutDifficulty.values.map((diff) {
                          return DropdownMenuItem(
                            value: diff,
                            child: Text(diff.displayName, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary)),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),

                      // 5. Exercises Checklist
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Pilih Gerakan Latihan', style: AppTextStyles.label),
                          Text(
                            'Durasi: $_totalDuration mnt',
                            style: AppTextStyles.caption.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      if (availableExercises.isEmpty)
                        AppCard(
                          padding: const EdgeInsets.all(20),
                          child: Center(
                            child: Text(
                              'Tidak ada gerakan tersedia untuk kategori ini.',
                              style: AppTextStyles.bodySmall,
                            ),
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: availableExercises.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final ex = availableExercises[index];
                            final isChecked = _selectedExerciseIds.contains(ex.id);

                            return AppCard(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              color: isChecked ? AppColors.limeLight.withValues(alpha: 0.5) : AppColors.surface,
                              child: CheckboxListTile(
                                value: isChecked,
                                onChanged: (val) {
                                  _onExerciseToggled(ex.id, ex.durationMinutes, val ?? false);
                                },
                                title: Text(
                                  ex.name,
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                subtitle: Text(
                                  '${ex.durationMinutes} menit • ${ex.estimatedCaloriesBurned.toInt()} kcal • Alat: ${ex.equipment}',
                                  style: AppTextStyles.caption,
                                ),
                                activeColor: AppColors.primary,
                                checkColor: Colors.white,
                                controlAffinity: ListTileControlAffinity.leading,
                                contentPadding: EdgeInsets.zero,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),

              // Bottom Action Button
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(
                    top: BorderSide(color: AppColors.border),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: const BorderSide(color: AppColors.border),
                        ),
                        child: Text(
                          'Batal',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _saveSchedule,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Simpan',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveSchedule() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedExerciseIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih minimal 1 gerakan latihan!'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final schedule = CustomWorkoutSchedule(
      id: 'sched_${DateTime.now().millisecondsSinceEpoch}',
      dayOfWeek: _selectedDay,
      title: _titleController.text.trim(),
      focus: _selectedFocus,
      difficulty: _selectedDifficulty,
      exerciseIds: _selectedExerciseIds.toList(),
      durationMinutes: _totalDuration,
    );

    // Save to provider
    ref.read(trainingProvider.notifier).addCustomSchedule(schedule);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Jadwal latihan berhasil dibuat!'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Navigator.pop(context);
  }
}
