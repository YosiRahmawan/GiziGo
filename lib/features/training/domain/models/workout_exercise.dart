import 'muscle_focus.dart';
import 'workout_difficulty.dart';

class WorkoutExercise {
  final String id;
  final String name;
  final MuscleFocus muscleFocus;
  final WorkoutDifficulty difficulty;
  final int durationMinutes;
  final double estimatedCaloriesBurned;
  final String equipment;
  final List<String> instructions;
  final int sets;
  final int reps;
  final int restSeconds;
  final String? videoUrl;
  final String? imageAsset;

  const WorkoutExercise({
    required this.id,
    required this.name,
    required this.muscleFocus,
    required this.difficulty,
    required this.durationMinutes,
    required this.estimatedCaloriesBurned,
    required this.equipment,
    required this.instructions,
    this.sets = 3,
    this.reps = 12,
    this.restSeconds = 60,
    this.videoUrl,
    this.imageAsset,
  });

  WorkoutExercise copyWith({
    String? id,
    String? name,
    MuscleFocus? muscleFocus,
    WorkoutDifficulty? difficulty,
    int? durationMinutes,
    double? estimatedCaloriesBurned,
    String? equipment,
    List<String>? instructions,
    int? sets,
    int? reps,
    int? restSeconds,
    String? videoUrl,
    String? imageAsset,
  }) {
    return WorkoutExercise(
      id: id ?? this.id,
      name: name ?? this.name,
      muscleFocus: muscleFocus ?? this.muscleFocus,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      estimatedCaloriesBurned: estimatedCaloriesBurned ?? this.estimatedCaloriesBurned,
      equipment: equipment ?? this.equipment,
      instructions: instructions ?? this.instructions,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      restSeconds: restSeconds ?? this.restSeconds,
      videoUrl: videoUrl ?? this.videoUrl,
      imageAsset: imageAsset ?? this.imageAsset,
    );
  }

  // Pre-configured exercise presets for the workout library
  static const List<WorkoutExercise> presets = [
    // Dada
    WorkoutExercise(
      id: 'ex_push_up',
      name: 'Push Up',
      muscleFocus: MuscleFocus.dada,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 25.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Mulai dalam posisi plank dengan tangan sedikit lebih lebar dari bahu.',
        'Turunkan tubuh hingga dada hampir menyentuh lantai.',
        'Dorong tubuh kembali ke posisi semula dengan kekuatan dada dan lengan.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_incline_push_up',
      name: 'Incline Push Up',
      muscleFocus: MuscleFocus.dada,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 20.0,
      equipment: 'Bangku / Kursi',
      instructions: [
        'Letakkan tangan di atas permukaan yang lebih tinggi seperti kursi atau meja.',
        'Turunkan tubuh dengan menjaga tubuh tetap lurus.',
        'Dorong kembali ke posisi awal.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_decline_push_up',
      name: 'Decline Push Up',
      muscleFocus: MuscleFocus.dada,
      difficulty: WorkoutDifficulty.lanjutan,
      durationMinutes: 6,
      estimatedCaloriesBurned: 35.0,
      equipment: 'Bangku / Kursi',
      instructions: [
        'Letakkan kaki di atas permukaan yang lebih tinggi (bangku) dan tangan di lantai.',
        'Turunkan dada perlahan ke arah lantai.',
        'Dorong tubuh kembali ke atas dengan stabil.',
        'Lakukan 3 set x 10 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_chest_dip',
      name: 'Chest Dip',
      muscleFocus: MuscleFocus.dada,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 8,
      estimatedCaloriesBurned: 45.0,
      equipment: 'Dip Bars / Kursi Sejajar',
      instructions: [
        'Posisikan tangan pada dip bar, angkat tubuh dengan lengan lurus.',
        'Condongkan tubuh sedikit ke depan dan tekuk siku untuk menurunkan tubuh.',
        'Dorong tubuh kembali ke atas hingga lengan lurus.',
        'Lakukan 3 set x 8 repetisi.'
      ],
    ),

    // Punggung
    WorkoutExercise(
      id: 'ex_dumbbell_row',
      name: 'Dumbbell Row',
      muscleFocus: MuscleFocus.punggung,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 8,
      estimatedCaloriesBurned: 40.0,
      equipment: 'Dumbbell / Botol Air',
      instructions: [
        'Pegang beban di satu tangan, letakkan lutut dan tangan satunya di atas bangku.',
        'Tarik beban ke arah pinggul dengan mengontraksikan otot punggung.',
        'Turunkan beban kembali secara perlahan.',
        'Lakukan 3 set x 12 repetisi per sisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_pull_up',
      name: 'Pull Up',
      muscleFocus: MuscleFocus.punggung,
      difficulty: WorkoutDifficulty.lanjutan,
      durationMinutes: 10,
      estimatedCaloriesBurned: 60.0,
      equipment: 'Pull Up Bar',
      instructions: [
        'Gantung pada bar dengan genggaman sedikit lebih lebar dari bahu.',
        'Tarik tubuh ke atas hingga dagu melewati bar.',
        'Turunkan tubuh perlahan ke posisi menggantung penuh.',
        'Lakukan 3 set x 6-8 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_superman',
      name: 'Superman Exercise',
      muscleFocus: MuscleFocus.punggung,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 18.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Berbaring telungkup di lantai dengan tangan lurus di depan.',
        'Angkat tangan, dada, dan kaki secara bersamaan dari lantai.',
        'Tahan posisi di atas selama 2 detik, lalu turunkan perlahan.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),

    // Kaki
    WorkoutExercise(
      id: 'ex_squat',
      name: 'Air Squat',
      muscleFocus: MuscleFocus.kaki,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 6,
      estimatedCaloriesBurned: 30.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Berdiri tegak dengan kaki selebar bahu.',
        'Turunkan pinggul seperti hendak duduk di kursi, pastikan lutut tidak melewati jari kaki.',
        'Dorong kembali ke atas menggunakan kekuatan paha dan tumit.',
        'Lakukan 3 set x 15 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_lunges',
      name: 'Walking Lunges',
      muscleFocus: MuscleFocus.kaki,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 8,
      estimatedCaloriesBurned: 42.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Melangkahlah ke depan dengan satu kaki, lalu turunkan pinggul.',
        'Kedua lutut harus membentuk sudut sekitar 90 derajat.',
        'Dorong dengan kaki depan untuk melangkah maju dengan kaki belakang.',
        'Lakukan 3 set x 10 langkah per kaki.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_glute_bridge',
      name: 'Glute Bridge',
      muscleFocus: MuscleFocus.kaki,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 22.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Berbaring telentang dengan lutut ditekuk dan telapak kaki di lantai.',
        'Angkat pinggul hingga tubuh membentuk garis lurus dari bahu ke lutut.',
        'Kencangkan otot bokong di posisi atas selama 2 detik.',
        'Lakukan 3 set x 15 repetisi.'
      ],
    ),

    // Perut
    WorkoutExercise(
      id: 'ex_plank',
      name: 'Forearm Plank',
      muscleFocus: MuscleFocus.perut,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 4,
      estimatedCaloriesBurned: 24.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Letakkan siku di lantai tepat di bawah bahu, luruskan kaki ke belakang.',
        'Kencangkan seluruh otot core (perut dan bokong), jaga tubuh tetap sejajar.',
        'Tahan posisi ini tanpa membiarkan pinggul turun.',
        'Lakukan 3 set x 45-60 detik.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_crunches',
      name: 'Abdominal Crunches',
      muscleFocus: MuscleFocus.perut,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 20.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Berbaring telentang, lutut ditekuk, tangan di belakang kepala.',
        'Angkat bahu dari lantai dengan mengontraksikan otot perut.',
        'Hembuskan napas saat naik, turunkan kembali perlahan.',
        'Lakukan 3 set x 15 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_russian_twist',
      name: 'Russian Twist',
      muscleFocus: MuscleFocus.perut,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 6,
      estimatedCaloriesBurned: 28.0,
      equipment: 'Berat Tubuh / Dumbbell',
      instructions: [
        'Duduk dengan lutut ditekuk dan kaki sedikit diangkat dari lantai.',
        'Condongkan tubuh ke belakang sekitar 45 derajat.',
        'Putar tubuh bagian atas ke kanan lalu ke kiri sambil membawa tangan.',
        'Lakukan 3 set x 20 putaran total.'
      ],
    ),

    // Bahu
    WorkoutExercise(
      id: 'ex_shoulder_press',
      name: 'Dumbbell Shoulder Press',
      muscleFocus: MuscleFocus.bahu,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 8,
      estimatedCaloriesBurned: 35.0,
      equipment: 'Dumbbell / Botol Air',
      instructions: [
        'Duduk atau berdiri tegak dengan memegang beban setinggi bahu.',
        'Dorong beban ke atas kepala hingga lengan lurus.',
        'Turunkan kembali perlahan ke posisi awal.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_lateral_raise',
      name: 'Lateral Raise',
      muscleFocus: MuscleFocus.bahu,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 6,
      estimatedCaloriesBurned: 22.0,
      equipment: 'Dumbbell / Botol Air',
      instructions: [
        'Berdiri tegak, pegang beban di samping tubuh.',
        'Angkat lengan ke samping hingga sejajar dengan bahu.',
        'Turunkan kembali perlahan untuk melatih deltoid samping.',
        'Lakukan 3 set x 15 repetisi.'
      ],
    ),

    // Lengan
    WorkoutExercise(
      id: 'ex_triceps_dip',
      name: 'Triceps Chair Dip',
      muscleFocus: MuscleFocus.lengan,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 25.0,
      equipment: 'Kursi / Bangku',
      instructions: [
        'Letakkan telapak tangan di tepi kursi, geser bokong keluar dari kursi.',
        'Tekuk siku ke belakang hingga sudut 90 derajat untuk menurunkan tubuh.',
        'Dorong kembali ke atas menggunakan kekuatan trisep.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_bicep_curl',
      name: 'Bicep Curl',
      muscleFocus: MuscleFocus.lengan,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 6,
      estimatedCaloriesBurned: 24.0,
      equipment: 'Dumbbell / Botol Air',
      instructions: [
        'Pegang beban dengan telapak tangan menghadap ke depan, siku rapat di samping.',
        'Tekuk siku untuk mengangkat beban ke arah bahu.',
        'Turunkan kembali secara perlahan.',
        'Lakukan 3 set x 12 repetisi.'
      ],
    ),

    // Cardio
    WorkoutExercise(
      id: 'ex_jumping_jack',
      name: 'Jumping Jacks',
      muscleFocus: MuscleFocus.cardio,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 5,
      estimatedCaloriesBurned: 40.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Berdiri tegak dengan kaki rapat dan tangan di samping.',
        'Lompat sambil membuka kaki lebar dan menepukkan tangan di atas kepala.',
        'Lompat kembali ke posisi awal.',
        'Lakukan 3 set x 45 detik.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_burpees',
      name: 'Burpees',
      muscleFocus: MuscleFocus.cardio,
      difficulty: WorkoutDifficulty.lanjutan,
      durationMinutes: 8,
      estimatedCaloriesBurned: 70.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Mulai dari posisi berdiri, lalu turun ke posisi squat dan letakkan tangan di lantai.',
        'Lompatkan kaki ke belakang ke posisi push up, lakukan push up.',
        'Lompatkan kaki kembali ke posisi squat, lalu lompat tegak ke udara dengan tangan ke atas.',
        'Lakukan 3 set x 10 repetisi.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_mountain_climber',
      name: 'Mountain Climbers',
      muscleFocus: MuscleFocus.cardio,
      difficulty: WorkoutDifficulty.menengah,
      durationMinutes: 5,
      estimatedCaloriesBurned: 45.0,
      equipment: 'Berat Tubuh',
      instructions: [
        'Mulai dalam posisi push up dengan tangan lurus.',
        'Tarik lutut kanan ke arah dada secara cepat, lalu kembalikan.',
        'Segera ganti dengan menarik lutut kiri ke dada, menyerupai gerakan berlari.',
        'Lakukan 3 set x 45 detik.'
      ],
    ),

    // Mobility
    WorkoutExercise(
      id: 'ex_cobra_stretch',
      name: 'Cobra Stretch',
      muscleFocus: MuscleFocus.mobility,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 4,
      estimatedCaloriesBurned: 12.0,
      equipment: 'Matras',
      instructions: [
        'Berbaring telungkup dengan tangan di lantai di samping dada.',
        'Dorong dada ke atas sambil menjaga pinggul tetap menempel di lantai.',
        'Rasakan peregangan pada perut dan punggung bawah.',
        'Tahan posisi selama 30 detik, ulangi 3 kali.'
      ],
    ),
    WorkoutExercise(
      id: 'ex_cat_cow',
      name: 'Cat-Cow Stretch',
      muscleFocus: MuscleFocus.mobility,
      difficulty: WorkoutDifficulty.pemula,
      durationMinutes: 4,
      estimatedCaloriesBurned: 10.0,
      equipment: 'Matras',
      instructions: [
        'Posisikan tubuh merangkak (tangan di bawah bahu, lutut di bawah pinggul).',
        'Tarik napas, turunkan perut ke lantai dan angkat dagu/dada (posisi Cow).',
        'Hembuskan napas, lengkungkan punggung ke atas dan tundukkan kepala (posisi Cat).',
        'Lakukan perlahan bergantian selama 2 menit.'
      ],
    ),
  ];
}
