import '../../../onboarding/providers/onboarding_provider.dart';
import '../models/muscle_focus.dart';
import '../models/workout_difficulty.dart';
import '../models/workout_exercise.dart';
import '../models/workout_plan.dart';

class RecommendationResult {
  final WorkoutPlan recommendedPlan;
  final String coachInsight;
  final Map<String, String> weeklySplit;

  const RecommendationResult({
    required this.recommendedPlan,
    required this.coachInsight,
    required this.weeklySplit,
  });
}

class WorkoutRecommendationService {
  WorkoutRecommendationService._();

  static RecommendationResult getRecommendation(OnboardingState userState) {
    // 1. Determine Difficulty Level based on Activity Level
    WorkoutDifficulty difficulty = WorkoutDifficulty.pemula;
    if (userState.activityLevel == ActivityLevel.moderatelyActive) {
      difficulty = WorkoutDifficulty.menengah;
    } else if (userState.activityLevel == ActivityLevel.veryActive ||
        userState.activityLevel == ActivityLevel.extraActive) {
      difficulty = WorkoutDifficulty.lanjutan;
    }

    // Age adjustment: if age > 40, cap difficulty at Menengah for safety
    bool isAgeSensitive = userState.age > 40;
    if (isAgeSensitive && difficulty == WorkoutDifficulty.lanjutan) {
      difficulty = WorkoutDifficulty.menengah;
    }

    // 2. Generate Weekly Split based on Goal + BMI
    final weeklySplit = _getWeeklySplit(userState.goal, userState.bmi, userState.somatotype);

    // 3. Generate Coach Insight Text
    final coachInsight = _generateCoachInsight(userState, difficulty, isAgeSensitive);

    // 4. Generate Today's Workout Plan
    final recommendedPlan = _generateTodayPlan(userState, difficulty, isAgeSensitive);

    return RecommendationResult(
      recommendedPlan: recommendedPlan,
      coachInsight: coachInsight,
      weeklySplit: weeklySplit,
    );
  }

  static Map<String, String> _getWeeklySplit(FitnessGoal goal, double bmi, Somatotype somatotype) {
    // Special split for underweight bulking (prioritize strength, reduce rest days)
    if (goal == FitnessGoal.bulking && bmi < 18.5) {
      return {
        'Senin': 'Full Body Strength',
        'Selasa': 'Rest / Mobility',
        'Rabu': 'Upper Body Strength',
        'Kamis': 'Rest',
        'Jumat': 'Lower Body Strength',
        'Sabtu': 'Core ringan / Mobility',
        'Minggu': 'Rest',
      };
    }

    switch (goal) {
      case FitnessGoal.bulking:
        return {
          'Senin': 'Push Day (Dada, Bahu)',
          'Selasa': 'Rest (Pemulihan)',
          'Rabu': 'Pull Day (Punggung, Bisep)',
          'Kamis': 'Rest (Pemulihan)',
          'Jumat': 'Leg Day (Kaki, Perut)',
          'Sabtu': 'Upper Body (Tubuh Atas)',
          'Minggu': 'Rest / Light Walk',
        };
      case FitnessGoal.cutting:
        return {
          'Senin': 'Full Body Strength',
          'Selasa': 'Low Impact Cardio',
          'Rabu': 'Rest (Pemulihan)',
          'Kamis': 'Upper Body Focus',
          'Jumat': 'Cardio + Core Burn',
          'Sabtu': 'Lower Body Focus',
          'Minggu': 'Rest / stretching',
        };
      case FitnessGoal.maintain:
        return {
          'Senin': 'Full Body Balanced',
          'Selasa': 'Rest (Pemulihan)',
          'Rabu': 'Cardio Ringan',
          'Kamis': 'Rest (Pemulihan)',
          'Jumat': 'Strength + Mobility',
          'Sabtu': 'Rest (Pemulihan)',
          'Minggu': 'Rest (Pemulihan)',
        };
      case FitnessGoal.leanBody:
        return {
          'Senin': 'Upper Body Athletic',
          'Selasa': 'Core + Cardio Burn',
          'Rabu': 'Rest (Pemulihan)',
          'Kamis': 'Lower Body Power',
          'Jumat': 'Full Body Shape',
          'Sabtu': 'Mobility Active',
          'Minggu': 'Rest (Pemulihan)',
        };
    }
  }

  static String _generateCoachInsight(
    OnboardingState user,
    WorkoutDifficulty difficulty,
    bool isAgeSensitive,
  ) {
    final goalText = _getGoalIndonesian(user.goal);
    final somatotypeText = _getSomatotypeIndonesian(user.somatotype);
    final bmiVal = user.bmi;
    final bmiCat = user.bmiCategoryIndonesian;

    // Special insight for underweight + bulking
    if (bmiVal < 18.5 && user.goal == FitnessGoal.bulking) {
      String mainInsight =
          'Berdasarkan target $goalText, BMI kamu yang masih di bawah ideal ($bmiCat), dan tipe tubuh $somatotypeText, Migo menyarankan latihan kekuatan tingkat ${difficulty.displayName} untuk membantu membangun massa otot secara bertahap. ';

      if (user.somatotype == Somatotype.ectomorph) {
        mainInsight += 'Sebagai Ectomorph, prioritaskan latihan kekuatan (strength training) dengan gerakan compound dan batasi kardio agar massa otot berkembang optimal. ';
        mainInsight += 'Migo merekomendasikan 3–4 sesi kekuatan per minggu dengan fokus pada gerakan dasar seperti Squat, Push Up, dan Glute Bridge.';
      } else {
        mainInsight += 'Fokus pada penambahan beban progresif dan kurangi kardio berlebih untuk memaksimalkan pertumbuhan otot.';
      }

      if (isAgeSensitive) {
        mainInsight += ' Migo juga menyesuaikan program untuk usia di atas 40 tahun dengan fokus pada mobilitas sendi dan intensitas yang aman.';
      }

      return mainInsight;
    }

    // General insight
    String mainInsight =
        'Berdasarkan target $goalText dan tipe tubuh $somatotypeText dengan tingkat aktivitas ${_getActivityLevelIndonesian(user.activityLevel)}, Migo menyarankan latihan tingkat ${difficulty.displayName}. ';

    // Somatotype specific advice
    switch (user.somatotype) {
      case Somatotype.ectomorph:
        mainInsight += 'Sebagai Ectomorph, prioritaskan latihan kekuatan (strength training) dengan gerakan compound dan batasi kardio agar massa otot berkembang optimal. ';
        break;
      case Somatotype.mesomorph:
        mainInsight += 'Tipe tubuh Mesomorph sangat responsif terhadap latihan kekuatan maupun kardio. Kombinasi yang seimbang akan memberikan hasil terbaik. ';
        break;
      case Somatotype.endomorph:
        mainInsight += 'Untuk tipe tubuh Endomorph, gabungan latihan kekuatan dan sirkuit kardio intensitas sedang sangat disarankan untuk memaksimalkan metabolisme tubuh. ';
        break;
    }

    // BMI adjustments and warnings
    if (bmiVal < 18.5) {
      mainInsight += 'Dengan kategori $bmiCat, Migo merekomendasikan fokus penuh pada kekuatan otot dengan beban tambahan dan kurangi kardio berlebih.';
    } else if (bmiVal >= 25.0 && bmiVal < 30.0) {
      mainInsight += 'Kategori $bmiCat: Kombinasikan latihan kekuatan untuk membangun otot aktif dengan kardio pembakar lemak agar pembakaran kalori harianmu optimal.';
    } else if (bmiVal >= 30.0) {
      mainInsight += 'Catatan Keamanan Migo: Karena BMI dalam kategori $bmiCat, sangat penting untuk memilih latihan dengan benturan rendah (low-impact) seperti squat terkontrol dan peregangan aktif untuk melindungi persendian lutut Anda.';
    }

    // Age adjustment note
    if (isAgeSensitive) {
      mainInsight += ' Migo juga menyesuaikan program untuk usia di atas 40 tahun dengan fokus pada mobilitas sendi, peregangan ekstra, dan intensitas yang aman.';
    }

    return mainInsight;
  }

  static String _getGoalIndonesian(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.bulking:
        return 'Bulking (Meningkatkan Massa Otot)';
      case FitnessGoal.cutting:
        return 'Cutting (Defisit Lemak)';
      case FitnessGoal.maintain:
        return 'Maintain (Menjaga Kebugaran)';
      case FitnessGoal.leanBody:
        return 'Lean Body (Tubuh Atletis)';
    }
  }

  static String _getSomatotypeIndonesian(Somatotype type) {
    switch (type) {
      case Somatotype.ectomorph:
        return 'Ectomorph';
      case Somatotype.mesomorph:
        return 'Mesomorph';
      case Somatotype.endomorph:
        return 'Endomorph';
    }
  }

  static String _getActivityLevelIndonesian(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentary:
        return 'Jarang Bergerak';
      case ActivityLevel.lightlyActive:
        return 'Ringan';
      case ActivityLevel.moderatelyActive:
        return 'Sedang';
      case ActivityLevel.veryActive:
        return 'Aktif';
      case ActivityLevel.extraActive:
        return 'Sangat Aktif';
    }
  }

  static WorkoutPlan _generateTodayPlan(
    OnboardingState user,
    WorkoutDifficulty difficulty,
    bool isAgeSensitive,
  ) {
    final weekday = DateTime.now().weekday; // 1 = Monday, ..., 7 = Sunday
    String title = '';
    String description = '';
    MuscleFocus focus = MuscleFocus.fullBody;
    List<WorkoutExercise> selectedExercises = [];
    String reason = '';

    // Standard presets reference
    final allPresets = WorkoutExercise.presets;

    // Filter rules
    bool isLowImpactPreferred = isAgeSensitive || user.bmi >= 30.0;

    // Choose title and focus according to weekday, goal, and BMI
    switch (user.goal) {
      case FitnessGoal.bulking:
        // Special handling for underweight bulking: strength-first, minimal rest days
        if (user.bmi < 18.5) {
          _buildUnderweightBulkingPlan(
            weekday: weekday,
            allPresets: allPresets,
            difficulty: difficulty,
            isLowImpactPreferred: isLowImpactPreferred,
            result: (t, d, f, e, r) {
              title = t;
              description = d;
              focus = f;
              selectedExercises = e;
              reason = r;
            },
          );
        } else {
          // Standard bulking plan
          if (weekday == 1 || weekday == 6) {
            title = 'Push Strength Day';
            description = 'Fokus pada kekuatan otot penekan seperti dada, bahu, dan lengan belakang.';
            focus = MuscleFocus.dada;
            reason = 'Membangun massa otot bagian atas melalui gerakan penekanan compound.';
            selectedExercises = _filterExercises(allPresets, [MuscleFocus.dada, MuscleFocus.bahu, MuscleFocus.lengan], difficulty, isLowImpactPreferred, 4);
          } else if (weekday == 3) {
            title = 'Pull Strength Day';
            description = 'Latihan penarik untuk punggung yang lebar dan bisep yang kuat.';
            focus = MuscleFocus.punggung;
            reason = 'Mengembangkan otot punggung dan penarik untuk postur yang seimbang.';
            selectedExercises = _filterExercises(allPresets, [MuscleFocus.punggung, MuscleFocus.lengan], difficulty, isLowImpactPreferred, 4);
          } else if (weekday == 5) {
            title = 'Leg Strength Day';
            description = 'Membangun kekuatan pondasi tubuh bagian bawah.';
            focus = MuscleFocus.kaki;
            reason = 'Meningkatkan pelepasan hormon pertumbuhan otot secara alami melalui latihan kaki besar.';
            selectedExercises = _filterExercises(allPresets, [MuscleFocus.kaki, MuscleFocus.perut], difficulty, isLowImpactPreferred, 4);
          } else {
            title = 'Active Recovery Mobility';
            description = 'Peregangan santai untuk membantu pemulihan serat otot.';
            focus = MuscleFocus.mobility;
            reason = 'Hari istirahat aktif untuk mengurangi pegal-pegal otot dan melancarkan sirkulasi.';
            selectedExercises = _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3);
          }
        }
        break;

      case FitnessGoal.cutting:
        if (weekday == 1 || weekday == 5) {
          title = 'Full Body Strength & Burn';
          description = 'Gabungan latihan beban seluruh tubuh untuk membakar energi secara efisien.';
          focus = MuscleFocus.fullBody;
          reason = 'Latihan beban seluruh tubuh memelihara otot saat defisit kalori.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.fullBody, MuscleFocus.dada, MuscleFocus.kaki, MuscleFocus.perut], difficulty, isLowImpactPreferred, 4);
        } else if (weekday == 2 || weekday == 4) {
          title = 'Low-Impact Cardio Burn';
          description = 'Kardio pembakaran lemak dengan aman.';
          focus = MuscleFocus.cardio;
          reason = 'Meningkatkan pengeluaran kalori harian tanpa membebani otot berlebihan.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.cardio, MuscleFocus.mobility], difficulty, isLowImpactPreferred, 4);
        } else if (weekday == 6) {
          title = 'Core & Cardio Burn';
          description = 'Fokus pada kekuatan core perut dan pembakaran lemak perut.';
          focus = MuscleFocus.perut;
          reason = 'Mengencangkan lingkar pinggang sekaligus memacu detak jantung.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.perut, MuscleFocus.cardio], difficulty, isLowImpactPreferred, 4);
        } else {
          title = 'Stretching & Recovery';
          description = 'Peregangan sendi-sendi utama untuk melepaskan ketegangan.';
          focus = MuscleFocus.mobility;
          reason = 'Mempercepat pembuangan asam laktat agar tubuh siap untuk siklus latihan berikutnya.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3);
        }
        break;

      case FitnessGoal.maintain:
        if (weekday == 1 || weekday == 5) {
          title = 'Full Body Balanced Workout';
          description = 'Program menjaga daya tahan otot dan jantung.';
          focus = MuscleFocus.fullBody;
          reason = 'Menjaga stamina keseluruhan dan fungsionalitas tubuh.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.fullBody, MuscleFocus.dada, MuscleFocus.punggung, MuscleFocus.kaki], difficulty, isLowImpactPreferred, 4);
        } else if (weekday == 3) {
          title = 'Light Cardio Stamina';
          description = 'Kardio intensitas sedang untuk kesehatan paru dan jantung.';
          focus = MuscleFocus.cardio;
          reason = 'Melatih sistem kardiovaskular agar tetap prima.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.cardio], difficulty, isLowImpactPreferred, 3);
        } else {
          title = 'Flexibility & Core Mobility';
          description = 'Peregangan otot kaku akibat aktivitas harian.';
          focus = MuscleFocus.mobility;
          reason = 'Menghindari cedera dan melatih kelenturan tubuh.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.mobility, MuscleFocus.perut], WorkoutDifficulty.pemula, true, 3);
        }
        break;

      case FitnessGoal.leanBody:
        if (weekday == 1 || weekday == 4) {
          title = 'Athletic Tone (Upper/Lower)';
          description = 'Membentuk definisi otot agar terlihat lebih atletis.';
          focus = MuscleFocus.fullBody;
          reason = 'Meningkatkan rasio otot-ke-lemak untuk tampilan tubuh kencang.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.dada, MuscleFocus.punggung, MuscleFocus.kaki, MuscleFocus.lengan], difficulty, isLowImpactPreferred, 4);
        } else if (weekday == 2 || weekday == 5) {
          title = 'Cardio Core Sculpt';
          description = 'Kombinasi melatih otot perut dan kardio sirkuit.';
          focus = MuscleFocus.perut;
          reason = 'Membakar lemak penutup otot perut sekaligus membentuk abs.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.perut, MuscleFocus.cardio], difficulty, isLowImpactPreferred, 4);
        } else if (weekday == 6) {
          title = 'Mobility Active Flow';
          description = 'Peregangan dinamis menjaga kelenturan otot tubuh atletis.';
          focus = MuscleFocus.mobility;
          reason = 'Meningkatkan jangkauan gerak sendi untuk mendukung performa latihan utama.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3);
        } else {
          title = 'Rest & Hydrate';
          description = 'Hari pemulihan total untuk sintesis protein optimal.';
          focus = MuscleFocus.mobility;
          reason = 'Memberikan waktu istirahat yang cukup bagi otot agar berkembang kencang.';
          selectedExercises = _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3);
        }
        break;
    }

    // Double check that we have at least some exercises
    if (selectedExercises.isEmpty) {
      selectedExercises = allPresets.take(3).toList();
    }

    int defaultSets(WorkoutDifficulty diff) {
      switch (diff) {
        case WorkoutDifficulty.pemula: return 2;
        case WorkoutDifficulty.menengah: return 3;
        case WorkoutDifficulty.lanjutan: return 4;
      }
    }

    int defaultReps(WorkoutDifficulty diff) {
      switch (diff) {
        case WorkoutDifficulty.pemula: return 10;
        case WorkoutDifficulty.menengah: return 12;
        case WorkoutDifficulty.lanjutan: return 12;
      }
    }

    int defaultRest(WorkoutDifficulty diff) {
      switch (diff) {
        case WorkoutDifficulty.pemula: return 60;
        case WorkoutDifficulty.menengah: return 60;
        case WorkoutDifficulty.lanjutan: return 45;
      }
    }

    final mappedExercises = selectedExercises.map((ex) {
      return ex.copyWith(
        sets: defaultSets(difficulty),
        reps: defaultReps(difficulty),
        restSeconds: defaultRest(difficulty),
      );
    }).toList();

    // Calculate total values dynamically
    int totalDuration = mappedExercises.fold(0, (sum, ex) => sum + ex.durationMinutes);
    double totalCalories = mappedExercises.fold(0.0, (sum, ex) => sum + ex.estimatedCaloriesBurned);

    return WorkoutPlan(
      id: 'plan_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      description: description,
      goalType: user.goal,
      difficulty: difficulty,
      focus: focus,
      durationMinutes: totalDuration,
      estimatedCaloriesBurned: totalCalories,
      exercises: mappedExercises,
      reason: reason,
    );
  }

  /// Builds the plan for underweight (BMI < 18.5) bulking users.
  /// Prioritizes strength training on most days; only Sunday is full rest.
  static void _buildUnderweightBulkingPlan({
    required int weekday,
    required List<WorkoutExercise> allPresets,
    required WorkoutDifficulty difficulty,
    required bool isLowImpactPreferred,
    required void Function(String title, String description, MuscleFocus focus, List<WorkoutExercise> exercises, String reason) result,
  }) {
    switch (weekday) {
      case 1: // Monday - Full Body Strength
        result(
          'Beginner Strength Builder',
          'Latihan kekuatan seluruh tubuh untuk membangun fondasi otot.',
          MuscleFocus.fullBody,
          _filterExercises(allPresets, [MuscleFocus.dada, MuscleFocus.kaki, MuscleFocus.punggung, MuscleFocus.perut], difficulty, isLowImpactPreferred, 4),
          'Membangun massa otot secara menyeluruh dengan gerakan compound dasar.',
        );
        break;
      case 2: // Tuesday - Rest / Light Mobility (supporting only)
        result(
          'Mobility Ringan',
          'Peregangan ringan untuk pemulihan otot setelah latihan kekuatan.',
          MuscleFocus.mobility,
          _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3),
          'Hari pemulihan ringan agar otot pulih sebelum sesi kekuatan berikutnya.',
        );
        break;
      case 3: // Wednesday - Upper Body Strength
        result(
          'Full Body Muscle Starter',
          'Fokus pada kekuatan otot tubuh atas: dada, bahu, dan lengan.',
          MuscleFocus.dada,
          _filterExercises(allPresets, [MuscleFocus.dada, MuscleFocus.bahu, MuscleFocus.lengan, MuscleFocus.punggung], difficulty, isLowImpactPreferred, 4),
          'Mengembangkan massa otot tubuh atas melalui latihan penekan dan penarik.',
        );
        break;
      case 4: // Thursday - Rest
        result(
          'Mobility Ringan',
          'Istirahat aktif ringan untuk regenerasi serat otot.',
          MuscleFocus.mobility,
          _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3),
          'Pemulihan aktif agar tubuh siap untuk sesi kekuatan berikutnya.',
        );
        break;
      case 5: // Friday - Lower Body Strength
        result(
          'Beginner Strength Builder',
          'Membangun kekuatan pondasi tubuh bagian bawah dan core.',
          MuscleFocus.kaki,
          _filterExercises(allPresets, [MuscleFocus.kaki, MuscleFocus.perut], difficulty, isLowImpactPreferred, 4),
          'Meningkatkan pelepasan hormon pertumbuhan otot melalui latihan kaki besar.',
        );
        break;
      case 6: // Saturday - Core / Light Strength
        result(
          'Core & Strength Ringan',
          'Latihan core ringan dan penguatan otot stabilisator.',
          MuscleFocus.perut,
          _filterExercises(allPresets, [MuscleFocus.perut, MuscleFocus.mobility], difficulty, isLowImpactPreferred, 3),
          'Memperkuat otot inti untuk mendukung performa latihan kekuatan utama.',
        );
        break;
      default: // Sunday - Full Rest
        result(
          'Hari Istirahat',
          'Istirahat total untuk sintesis protein dan pemulihan otot.',
          MuscleFocus.mobility,
          _filterExercises(allPresets, [MuscleFocus.mobility], WorkoutDifficulty.pemula, true, 3),
          'Memberikan waktu istirahat penuh bagi otot agar massa otot berkembang optimal.',
        );
        break;
    }
  }

  static List<WorkoutExercise> _filterExercises(
    List<WorkoutExercise> presets,
    List<MuscleFocus> focuses,
    WorkoutDifficulty difficulty,
    bool isLowImpactPreferred,
    int limit,
  ) {
    List<WorkoutExercise> filtered = presets.where((ex) {
      // Check focus muscle
      final matchesFocus = focuses.contains(ex.muscleFocus);

      // Check difficulty: prefer exact match, or at least <= user's difficulty
      final matchesDiff = ex.difficulty.index <= difficulty.index;

      // Low-impact safety filter (avoid burpees, decline push ups, or other extreme movements for over-40 or heavy BMI)
      bool passesSafety = true;
      if (isLowImpactPreferred) {
        if (ex.id == 'ex_burpees' || ex.id == 'ex_decline_push_up') {
          passesSafety = false;
        }
      }

      return matchesFocus && matchesDiff && passesSafety;
    }).toList();

    // If we have nothing, relax difficulty constraints
    if (filtered.isEmpty) {
      filtered = presets.where((ex) => focuses.contains(ex.muscleFocus)).toList();
    }

    // Sort by name or id to maintain deterministic layout
    filtered.sort((a, b) => a.name.compareTo(b.name));

    // Limit the results to avoid huge list in a single session
    return filtered.take(limit).toList();
  }
}
