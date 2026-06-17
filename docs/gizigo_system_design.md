# Dokumen Desain Sistem GiziGo: Flow, ERD, LRS, dan Logika Bisnis

Dokumen ini menjelaskan rancangan sistem GiziGo secara mendalam, mencakup arsitektur sistem, alur integrasi antar-modul berbasis struktur direktori, Entity Relationship Diagram (ERD), Logical Record Structure (LRS), Alur Kerja Sistem (*System Workflows*), serta penjelasan rumus kalkulasi medis dan olahraga yang diterapkan pada aplikasi GiziGo.

---

## 1. Arsitektur & Gambaran Umum Sistem GiziGo

GiziGo adalah aplikasi mobile kesehatan personal yang menggabungkan pelacakan nutrisi, rekomendasi program latihan fisik dinamis, dan gamifikasi asisten pintar bernama **Migo**. 

Sistem ini didesain menggunakan arsitektur modular yang membagi fungsi utama menjadi:
- **Onboarding & Analisis Biometrik**: Mengumpulkan metrik fisik pengguna dan menghitung indeks kesehatan (BMI, BMR, TDEE) serta merekomendasikan target kalori harian dan sasaran kebugaran (*Fitness Goal*).
- **Manajemen Nutrisi (Nutrition Tracker)**: Mencatat konsumsi makanan harian (*breakfast, lunch, dinner, snack*) dan melacak keseimbangan kalori harian (*Calorie Balance*).
- **Program Latihan Fisik (Training Module)**: Memberikan program latihan yang disesuaikan secara otomatis berdasarkan profil fisik, batasan usia, dan target kebugaran. Menyediakan fitur *custom workout schedule* dan pelacakan latihan secara *real-time* dengan sistem set dan timer.
- **Sistem Gamifikasi (Migo Mascot)**: Memotivasi pengguna dengan memberikan XP dari misi harian (*Daily Missions*) dan tantangan bos (*Boss Challenge*) guna meningkatkan level dan memicu evolusi Migo (*Seed -> Sprout -> Guardian -> Champion -> Legend*).

---

## 2. Alur Integrasi Sistem (System Flowchart)

Diagram alir di bawah ini menggambarkan alur integrasi fungsional dan data dari modul autentikasi/onboarding, pelacakan nutrisi harian (makanan), pelacakan latihan fisik (workout), hingga modul gamifikasi Migo sesuai dengan struktur folder yang ada di workspace proyek GiziGo.

```mermaid
flowchart TD
    %% Definisi Modul Berdasarkan Struktur Direktori %%
    subgraph Modul_Auth [lib/features/auth & onboarding]
        direction TB
        F_Welcome[welcome_screen.dart] -->|Mulai Onboarding| P_OnboardProv[onboarding_provider.dart]
        P_OnboardProv -->|Pilih Goal Kebugaran| F_GoalSelect[goal_selection_screen.dart]
        F_GoalSelect -->|Simpan Akun & Selesaikan| F_LoginReg[login_register_screen.dart]
    end

    subgraph Modul_Analysis [lib/features/analysis]
        direction TB
        F_ResultScreen[body_analysis_result_screen.dart] <-->|Analisis Data Biometrik| S_GoalRec[goal_recommendation_service.dart]
    end

    subgraph Modul_Dashboard [lib/features/dashboard]
        direction TB
        F_Dashboard[dashboard_screen.dart] <-->|Pilih Tab / Navigasi Harian| P_TabProv[dashboard_tab_provider.dart]
    end

    subgraph Modul_Nutrition [lib/features/nutrition]
        direction TB
        F_Nutrition[nutrition_screen / screens/] -->|Pencatatan Makanan & Nutrisi| P_NutriProv[nutrition_provider.dart]
        P_NutriProv -->|Pencarian Item Referensi| F_FoodDb[food_database.dart]
    end

    subgraph Modul_Training [lib/features/training]
        direction TB
        F_Training[training_screen.dart] -->|Pilih Program & Rencana Harian| P_TrainProv[training_provider.dart]
        P_TrainProv -->|Rekomendasi Cerdas| S_WorkRec[workout_recommendation_service.dart]
        F_Training -->|Mulai Gerakan Olahraga| F_WorkoutSession[workout_session_screen.dart]
        F_WorkoutSession -->|Kontrol Set & Timer Latihan| P_SessionProv[workout_session_provider.dart]
    end

    subgraph Modul_Migo [lib/features/migo]
        direction TB
        F_MigoCoach[migo_coach_card.dart] -->|Tampilkan companion & Evolution| P_MigoProv[migo_provider.dart]
    end

    subgraph Modul_Profile [lib/features/profile]
        direction TB
        F_Profile[profile_screen.dart] -->|Edit Biometrik / Reset / Logout| P_OnboardProv
    end

    %% Integrasi & Aliran Data Lintas Direktori/Modul %%
    P_OnboardProv -->|1. Hitung BMR/TDEE/BMI| F_ResultScreen
    F_LoginReg -->|2. Inisialisasi Session Selesai| F_Dashboard
    
    F_Dashboard -->|Navigasi Menu 1| F_Nutrition
    F_Dashboard -->|Navigasi Menu 2| F_Training
    F_Dashboard -->|Navigasi Menu 3| F_Profile
    
    P_NutriProv -->|Update Sisa Kalori Harian| F_Dashboard
    P_MigoProv -->|Tampilkan Avatar Sesuai Stage & Level| F_Dashboard

    %% Alur Kerja Penyelasaian Workout %%
    P_SessionProv -->|Sesi Selesai: Tambah Kalori Terbakar| P_NutriProv
    P_SessionProv -->|Sesi Selesai: Berikan XP reward ke Migo| P_MigoProv
```

### Penjelasan Alur Integrasi & Konsekuensi Bisnis
- **Autentikasi & Onboarding (`lib/features/auth` & `lib/features/onboarding`)**: Pengguna baru mengawali perjalanannya dengan menginput data biometrik. State diatur secara reaktif oleh `onboardingProvider`. Rekomendasi goal kebugaran diproses oleh `GoalRecommendationService` (`lib/features/analysis`) sebelum data disimpan di penyimpanan lokal dan akun pengguna didaftarkan.
- **Dashboard (`lib/features/dashboard`)**: Merupakan halaman utama (*Hub*) yang mengamati (*watch*) state dari `nutritionProvider`, `trainingProvider`, dan `migoProvider` secara bersamaan.
- **Pelacakan Nutrisi (`lib/features/nutrition`)**: Pengguna mencatat konsumsi makanan harian dengan mencocokkan data di `FoodDatabase`. Penambahan log makanan akan memperbarui state `consumedCalories` yang didengar oleh dashboard untuk memperbarui progress ring kalori masuk.
- **Modul Latihan (`lib/features/training`)**: Rencana latihan disesuaikan secara dinamis oleh `WorkoutRecommendationService` berdasarkan data usia dan BMI pengguna. Saat pengguna memulai workout di `WorkoutSessionScreen`, `workoutSessionProvider` mengambil alih pengelolaan state waktu latihan secara riil.
- **Integrasi Gamifikasi (`lib/features/migo`)**: Ketika latihan selesai, `workoutSessionProvider` mengirimkan kalori terbakar ke `nutritionProvider` dan memicu penambahan XP pada `migoProvider`. Pembaruan ini memastikan evolusi maskot Migo tersinkronisasi langsung dengan usaha fisik nyata pengguna.
- **Profil (`lib/features/profile`)**: Modul profil dapat memperbarui data biometrik yang langsung memicu pembaruan BMR, TDEE, dan target kalori baru, serta menyediakan fungsi *Reset Data* atau *Logout* yang menghapus session local.

---

## 3. Entity Relationship Diagram (ERD)

Diagram di bawah ini menggambarkan struktur entitas logis serta hubungan kardinalitas antar entitas dalam sistem GiziGo menggunakan notasi *Crow's Foot*.

```mermaid
erDiagram
    USERS {
        VARCHAR_36 id PK
        VARCHAR_100 name
        VARCHAR_100 email "UNIQUE"
        VARCHAR_10 gender
        INT age
        DOUBLE height
        DOUBLE weight
        VARCHAR_20 activity_level
        VARCHAR_20 somatotype
        DOUBLE bmi
        DOUBLE bmr
        DOUBLE tdee
        VARCHAR_20 fitness_goal
        INT current_streak
        INT longest_streak
        INT challenge_day
        TIMESTAMP created_at
    }
    
    MIGO_PROGRESS {
        VARCHAR_36 user_id PK, FK
        INT level
        INT xp
        VARCHAR_30 mood
        VARCHAR_20 stage
    }

    FOOD_ITEMS {
        VARCHAR_50 id PK
        VARCHAR_150 name
        DOUBLE calories
        DOUBLE protein
        DOUBLE carbs
        DOUBLE fat
        VARCHAR_50 portion_label
        VARCHAR_255 image_asset
    }

    FOOD_ENTRIES {
        VARCHAR_36 id PK
        VARCHAR_36 user_id FK
        VARCHAR_150 name
        DOUBLE calories
        DOUBLE protein
        DOUBLE carbs
        DOUBLE fat
        VARCHAR_50 portion_label
        VARCHAR_20 meal_type
        VARCHAR_255 image_path
        TIMESTAMP created_at
    }

    WORKOUT_EXERCISES {
        VARCHAR_50 id PK
        VARCHAR_100 name
        VARCHAR_20 muscle_focus
        VARCHAR_15 difficulty
        INT duration_minutes
        DOUBLE estimated_calories_burned
        VARCHAR_100 equipment
        TEXT instructions
        INT sets
        INT reps
        INT rest_seconds
        VARCHAR_255 video_url
        VARCHAR_255 image_asset
    }

    WORKOUT_PLANS {
        VARCHAR_50 id PK
        VARCHAR_150 title
        TEXT description
        VARCHAR_20 goal_type
        VARCHAR_15 difficulty
        VARCHAR_20 focus
        INT duration_minutes
        DOUBLE estimated_calories_burned
        TEXT reason
    }

    WORKOUT_PLAN_EXERCISES {
        VARCHAR_50 workout_plan_id PK, FK
        VARCHAR_50 exercise_id PK, FK
        INT sequence_order
    }

    CUSTOM_WORKOUT_SCHEDULES {
        VARCHAR_36 id PK
        VARCHAR_36 user_id FK
        VARCHAR_15 day_of_week
        VARCHAR_150 title
        VARCHAR_20 focus
        VARCHAR_15 difficulty
        INT duration_minutes
    }

    CUSTOM_SCHEDULE_EXERCISES {
        VARCHAR_36 schedule_id PK, FK
        VARCHAR_50 exercise_id PK, FK
        INT sequence_order
    }

    BOSS_CHALLENGES {
        VARCHAR_30 id PK
        INT milestone_day
        VARCHAR_150 title
        TEXT description
        VARCHAR_20 focus
        INT duration_minutes
        DOUBLE estimated_calories_burned
        INT xp_reward
        VARCHAR_50 badge_reward
    }

    BOSS_CHALLENGE_EXERCISES {
        VARCHAR_30 boss_challenge_id PK, FK
        VARCHAR_50 exercise_id PK, FK
        INT sequence_order
    }

    USER_COMPLETED_BOSS_CHALLENGES {
        VARCHAR_36 user_id PK, FK
        VARCHAR_30 boss_challenge_id PK, FK
        TIMESTAMP completed_at
    }

    USER_UNLOCKED_BADGES {
        VARCHAR_36 user_id PK, FK
        VARCHAR_50 badge_name PK
        TIMESTAMP unlocked_at
    }

    USER_COMPLETED_DAILY_MISSIONS {
        VARCHAR_36 user_id PK, FK
        VARCHAR_100 mission_composite_key PK
        TIMESTAMP completed_at
    }

    USERS ||--|| MIGO_PROGRESS : "has_progress_of"
    USERS ||--o{ FOOD_ENTRIES : "logs_food_intake"
    USERS ||--o{ CUSTOM_WORKOUT_SCHEDULES : "manually_schedules"
    USERS ||--o{ USER_COMPLETED_BOSS_CHALLENGES : "conquers"
    USERS ||--o{ USER_UNLOCKED_BADGES : "owns"
    USERS ||--o{ USER_COMPLETED_DAILY_MISSIONS : "accomplishes"

    WORKOUT_PLANS ||--o{ WORKOUT_PLAN_EXERCISES : "associates"
    WORKOUT_EXERCISES ||--o{ WORKOUT_PLAN_EXERCISES : "belongs_to_plan"

    CUSTOM_WORKOUT_SCHEDULES ||--o{ CUSTOM_SCHEDULE_EXERCISES : "structures"
    WORKOUT_EXERCISES ||--o{ CUSTOM_SCHEDULE_EXERCISES : "belongs_to_schedule"

    BOSS_CHALLENGES ||--o{ BOSS_CHALLENGE_EXERCISES : "contains"
    WORKOUT_EXERCISES ||--o{ BOSS_CHALLENGE_EXERCISES : "belongs_to_challenge"

    USER_COMPLETED_BOSS_CHALLENGES }o--|| BOSS_CHALLENGES : "references_challenge"
```

### Penjelasan Detail Kardinalitas ERD & Aturan Bisnis
1. **USERS ke MIGO_PROGRESS (1:1 / One-to-One)**:
   * **Deskripsi**: Setiap record dalam tabel `USERS` terhubung ke tepat satu record dalam `MIGO_PROGRESS`. Secara logis, setiap satu pengguna hanya diperkenankan memiliki satu maskot pendamping virtual yang kemajuannya diikat langsung oleh ID pengguna tersebut.
   * **Konsekuensi Bisnis**: Relasi ini memiliki batasan integritas referensial yang ketat. Jika akun pengguna dihapus (`ON DELETE CASCADE`), record terkait pada tabel `MIGO_PROGRESS` harus ikut terhapus secara otomatis untuk mencegah adanya data yatim (*orphan data*) yang memakan ruang penyimpanan.
2. **USERS ke FOOD_ENTRIES (1:N / One-to-Many)**:
   * **Deskripsi**: Satu pengguna dapat mencatat banyak asupan makanan dari waktu ke waktu (*One-to-Many*), namun satu catatan log makanan harian hanya boleh dikaitkan ke satu pengguna tertentu yang mengonsumsinya.
   * **Konsekuensi Bisnis**: Relasi ini mendukung akumulasi kalori harian secara historis. Jika pengguna menghapus akunnya, seluruh riwayat makanannya (`FOOD_ENTRIES`) harus dihapus (`ON DELETE CASCADE`) untuk mematuhi regulasi privasi data (GDPR / UU PDP). Namun, jika sistem memerlukan data agregat anonim untuk keperluan riset gizi, foreign key `user_id` dapat diset NULL (`ON DELETE SET NULL`) setelah kolom identitas personal pengguna dibersihkan.
3. **USERS ke CUSTOM_WORKOUT_SCHEDULES (1:N / One-to-Many)**:
   * **Deskripsi**: Pengguna dapat menyusun rencana latihan mingguan sendiri yang disimpan sebagai jadwal kustom (misal: Senin - Dada, Rabu - Kaki). Relasi ini memungkinkan pengguna memiliki 0 hingga banyak jadwal latihan kustom dalam seminggu.
   * **Konsekuensi Bisnis**: Penghapusan akun pengguna memicu penghapusan otomatis terhadap jadwal kustom mereka. Penghapusan jadwal kustom juga akan menghapus detail pemetaan gerakan pada tabel junction `CUSTOM_SCHEDULE_EXERCISES` tanpa memengaruhi entitas katalog utama `WORKOUT_EXERCISES`.
4. **Relasi Many-to-Many antara Latihan (Workout) dengan Gerakan (Exercises)**:
   * **Deskripsi**: Hubungan ini muncul pada tiga kondisi bisnis: paket rekomendasi (`WORKOUT_PLANS`), jadwal latihan kustom (`CUSTOM_WORKOUT_SCHEDULES`), dan tantangan bos (`BOSS_CHALLENGES`). Masing-masing entitas tersebut berisi banyak gerakan latihan, dan sebaliknya satu gerakan latihan dapat dimasukkan ke dalam banyak rencana latihan. Hubungan Banyak-ke-Banyak ini dipecah menggunakan tiga tabel junction: `WORKOUT_PLAN_EXERCISES`, `CUSTOM_SCHEDULE_EXERCISES`, dan `BOSS_CHALLENGE_EXERCISES`.
   * **Konsekuensi Bisnis**: Kolom `sequence_order` ditambahkan pada tabel junction untuk merepresentasikan urutan gerakan secara sekuensial saat latihan dimulai. Aturan penghapusan pada sisi `WORKOUT_EXERCISES` (katalog gerakan utama) adalah `ON DELETE RESTRICT`. Artinya, gerakan olahraga di katalog dilarang dihapus apabila gerakan tersebut masih digunakan oleh rencana latihan aktif atau jadwal kustom pengguna guna menghindari kegagalan render UI.

---

## 4. Logical Record Structure (LRS)

Bagan LRS di bawah ini mentransformasikan ERD logis menjadi struktur relasional fisik database, menunjukkan tipe data, primary key, foreign key, serta hubungan relasi setelah proses dekomposisi relasi Banyak-ke-Banyak.

```mermaid
classDiagram
    class USERS {
        +VARCHAR_36 id [PK]
        +VARCHAR_100 name
        +VARCHAR_100 email [UNIQUE]
        +VARCHAR_10 gender
        +INT age
        +DOUBLE height
        +DOUBLE weight
        +VARCHAR_20 activity_level
        +VARCHAR_20 somatotype
        +DOUBLE bmi
        +DOUBLE bmr
        +DOUBLE tdee
        +VARCHAR_20 fitness_goal
        +INT current_streak
        +INT longest_streak
        +INT challenge_day
        +TIMESTAMP created_at
    }

    class MIGO_PROGRESS {
        +VARCHAR_36 user_id [PK, FK -> USERS.id]
        +INT level
        +INT xp
        +VARCHAR_30 mood
        +VARCHAR_20 stage
    }

    class FOOD_ENTRIES {
        +VARCHAR_36 id [PK]
        +VARCHAR_36 user_id [FK -> USERS.id]
        +VARCHAR_150 name
        +DOUBLE calories
        +DOUBLE protein
        +DOUBLE carbs
        +DOUBLE fat
        +VARCHAR_50 portion_label
        +VARCHAR_20 meal_type
        +VARCHAR_255 image_path
        +TIMESTAMP created_at
    }

    class FOOD_ITEMS {
        +VARCHAR_50 id [PK]
        +VARCHAR_150 name
        +DOUBLE calories
        +DOUBLE protein
        +DOUBLE carbs
        +DOUBLE fat
        +VARCHAR_50 portion_label
        +VARCHAR_255 image_asset
    }

    class WORKOUT_EXERCISES {
        +VARCHAR_50 id [PK]
        +VARCHAR_100 name
        +VARCHAR_20 muscle_focus
        +VARCHAR_15 difficulty
        +INT duration_minutes
        +DOUBLE estimated_calories_burned
        +VARCHAR_100 equipment
        +TEXT instructions
        +INT sets
        +INT reps
        +INT rest_seconds
        +VARCHAR_255 video_url
        +VARCHAR_255 image_asset
    }

    class WORKOUT_PLANS {
        +VARCHAR_50 id [PK]
        +VARCHAR_150 title
        +TEXT description
        +VARCHAR_20 goal_type
        +VARCHAR_15 difficulty
        +VARCHAR_20 focus
        +INT duration_minutes
        +DOUBLE estimated_calories_burned
        +TEXT reason
    }

    class WORKOUT_PLAN_EXERCISES {
        +VARCHAR_50 workout_plan_id [PK, FK -> WORKOUT_PLANS.id]
        +VARCHAR_50 exercise_id [PK, FK -> WORKOUT_EXERCISES.id]
        +INT sequence_order
    }

    class CUSTOM_WORKOUT_SCHEDULES {
        +VARCHAR_36 id [PK]
        +VARCHAR_36 user_id [FK -> USERS.id]
        +VARCHAR_15 day_of_week
        +VARCHAR_150 title
        +VARCHAR_20 focus
        +VARCHAR_15 difficulty
        +INT duration_minutes
    }

    class CUSTOM_SCHEDULE_EXERCISES {
        +VARCHAR_36 schedule_id [PK, FK -> CUSTOM_WORKOUT_SCHEDULES.id]
        +VARCHAR_50 exercise_id [PK, FK -> WORKOUT_EXERCISES.id]
        +INT sequence_order
    }

    class BOSS_CHALLENGES {
        +VARCHAR_30 id [PK]
        +INT milestone_day
        +VARCHAR_150 title
        +TEXT description
        +VARCHAR_20 focus
        +INT duration_minutes
        +DOUBLE estimated_calories_burned
        +INT xp_reward
        +VARCHAR_50 badge_reward
    }

    class BOSS_CHALLENGE_EXERCISES {
        +VARCHAR_30 boss_challenge_id [PK, FK -> BOSS_CHALLENGES.id]
        +VARCHAR_50 exercise_id [PK, FK -> WORKOUT_EXERCISES.id]
        +INT sequence_order
    }

    class USER_COMPLETED_BOSS_CHALLENGES {
        +VARCHAR_36 user_id [PK, FK -> USERS.id]
        +VARCHAR_30 boss_challenge_id [PK, FK -> BOSS_CHALLENGES.id]
        +TIMESTAMP completed_at
    }

    class USER_UNLOCKED_BADGES {
        +VARCHAR_36 user_id [PK, FK -> USERS.id]
        +VARCHAR_50 badge_name [PK]
        +TIMESTAMP unlocked_at
    }

    class USER_COMPLETED_DAILY_MISSIONS {
        +VARCHAR_36 user_id [PK, FK -> USERS.id]
        +VARCHAR_100 mission_composite_key [PK]
        +TIMESTAMP completed_at
    }

    USERS "1" --> "1" MIGO_PROGRESS : user_id
    USERS "1" --> "0..*" FOOD_ENTRIES : user_id
    USERS "1" --> "0..*" CUSTOM_WORKOUT_SCHEDULES : user_id
    USERS "1" --> "0..*" USER_COMPLETED_BOSS_CHALLENGES : user_id
    USERS "1" --> "0..*" USER_UNLOCKED_BADGES : user_id
    USERS "1" --> "0..*" USER_COMPLETED_DAILY_MISSIONS : user_id

    WORKOUT_PLANS "1" --> "0..*" WORKOUT_PLAN_EXERCISES : workout_plan_id
    WORKOUT_EXERCISES "1" --> "0..*" WORKOUT_PLAN_EXERCISES : exercise_id

    CUSTOM_WORKOUT_SCHEDULES "1" --> "0..*" CUSTOM_SCHEDULE_EXERCISES : schedule_id
    WORKOUT_EXERCISES "1" --> "0..*" CUSTOM_SCHEDULE_EXERCISES : exercise_id

    BOSS_CHALLENGES "1" --> "0..*" BOSS_CHALLENGE_EXERCISES : boss_challenge_id
    WORKOUT_EXERCISES "1" --> "0..*" BOSS_CHALLENGE_EXERCISES : exercise_id

    USER_COMPLETED_BOSS_CHALLENGES "0..*" --> "1" BOSS_CHALLENGES : boss_challenge_id
```

### Penjelasan Detail Kardinalitas LRS & Optimalisasi Database
1. **Dekomposisi Banyak-ke-Banyak (Junction Tables)**:
   * Relasi `WORKOUT_PLANS` ke `WORKOUT_EXERCISES` ditangani oleh tabel `WORKOUT_PLAN_EXERCISES`. Di tingkat fisik LRS, tabel ini memiliki Kunci Komposit (*Composite Primary Key*) yang terdiri dari kombinasi `workout_plan_id` dan `exercise_id`.
   * Hal serupa diterapkan pada `CUSTOM_SCHEDULE_EXERCISES` (`schedule_id` dan `exercise_id`) serta `BOSS_CHALLENGE_EXERCISES` (`boss_challenge_id` dan `exercise_id`).
   * **Manfaat Struktur**: Pendekatan ini menghindari redudansi penyimpanan data detail gerakan latihan yang berukuran besar (seperti instruksi berbentuk text dan url video) dan mempertahankan normalisasi bentuk ketiga (3NF).
2. **Kunci Komposit Idempotensi Misi Harian (`USER_COMPLETED_DAILY_MISSIONS`)**:
   * Kolom `mission_composite_key` menggunakan kombinasi string `Tanggal:ID_Misi` (contoh: `2026-06-15:mission_drink_2l`). Pemanfaatan kunci ini di tingkat database fisik mencegah terjadinya duplikasi log penyelesaian misi harian oleh user yang sama pada tanggal yang sama. Integritas data ini krusial untuk mencegah kecurangan (*exploit*) perolehan XP maskot Migo.
3. **Penerapan Indeks & Foreign Key**:
   * Setiap tabel transaksi yang mengacu pada tabel pengguna (seperti `FOOD_ENTRIES` dan `CUSTOM_WORKOUT_SCHEDULES`) wajib memiliki indeks pada kolom `user_id`. Indeks ini sangat penting untuk mengoptimalkan performa kueri baca (*READ operations*) saat menampilkan ringkasan data harian di dashboard pengguna.

---

## 5. Flow Sistem (System Workflows)

Bagian ini memaparkan alur operasional utama aplikasi GiziGo, dari proses awal onboarding hingga siklus gamifikasi harian.

### 5.1. Alur Onboarding & Kalkulasi Rekomendasi Kesehatan
Alur ini dijalankan saat pertama kali pengguna masuk ke aplikasi untuk menentukan profil metabolik dan rencana kebugaran awal mereka.

```mermaid
graph TD
    A[Welcome Screen] --> B[Input Data Profil: Nama, Email, Jenis Kelamin, Usia, TB, BB, Aktivitas, Somatotype]
    B --> C[Hitung Indeks Massa Tubuh: BMI = Berat / Height_m^2]
    C --> D[Kalkulasi Basal Metabolic Rate BMR via rumus Mifflin-St Jeor]
    D --> E[Kalkulasi Total Pengeluaran Energi Harian TDEE = BMR * FaktorAktivitas]
    E --> F[GoalRecommendationService merekomendasikan Target Kalori & Goal Kebugaran berdasarkan BMI]
    F --> G{Pengguna Menyetujui Profil?}
    G -->|Ya| H[Simpan data di LocalStorage via LocalStorageService]
    H --> I[Buat rekomendasi Workout Plan harian & Weekly Split otomatis]
    I --> J[Inisialisasi Migo Mascot: Level 1, XP 0, Status: Seed]
    G -->|Tidak/Edit| B
```

### 5.2. Alur Pencatatan Nutrisi & Sinkronisasi Kalori Harian
Alur pencatatan makanan dan penghitungan defisit/surplus kalori yang terhubung secara dinamis dengan aktivitas olahraga yang diselesaikan.

```mermaid
sequenceDiagram
    autonumber
    actor User as Pengguna
    participant Dashboard as Halaman Utama (Dashboard)
    participant NutriProv as NutritionNotifier (nutritionProvider)
    participant DB as FoodDatabase
    
    User->>Dashboard: Klik tombol tambah makanan (+)
    Dashboard->>User: Tampilkan formulir pencarian makanan
    User->>Dashboard: Input kata kunci (misal: "Telur Rebus")
    Dashboard->>DB: Cari item makanan `FoodDatabase.search(query)`
    DB-->>Dashboard: Kembalikan daftar FoodItem yang cocok
    User->>Dashboard: Pilih item makanan & pilih tipe makan (Breakfast/Lunch/Dinner/Snack)
    User->>Dashboard: Klik "Simpan Log Makanan"
    Dashboard->>NutriProv: Panggil fungsi `addFoodEntry(...)`
    Note over NutriProv: Hitung total consumedCalories,<br/>protein, carbs, fat secara dinamis.
    NutriProv-->>Dashboard: State diperbarui (UI re-render otomatis)
    Note over Dashboard: Hitung Sisa Kalori:<br/>Remaining = Target - Consumed + Burned
    Dashboard->>User: Tampilkan sisa kalori terbaru pada progress ring
```

### 5.3. Alur Pelacakan Latihan & Timer Workout Session
Menjelaskan status-status (*state transitions*) yang dilewati saat latihan dimulai, set demi set dikerjakan, hingga sesi selesai.

```mermaid
stateDiagram-v2
    [*] --> Idle : Sesi Latihan Dimulai (startSession)
    Idle --> Running : Klik Tombol "Mulai" (startTimer)
    Running --> Paused : Klik Tombol "Pause" (pauseTimer)
    Paused --> Running : Klik Tombol "Lanjutkan" (resumeTimer)
    
    Running --> Resting : Klik "Selesai Set" / Selesai Repetisi (completeSet)
    Note right of Resting : Timer hitung mundur istirahat berjalan
    
    Resting --> Running : Klik "Lewati Istirahat" / Waktu Habis
    Note right of Running : Masuk ke Set berikutnya
    
    Running --> NextExercise : Klik "Selesai Set Terakhir" pada gerakan
    NextExercise --> Running : Mulai Gerakan Baru (index++)
    
    Running --> SessionCompleted : Seluruh Gerakan Selesai
    Resting --> SessionCompleted : Klik "Selesai Latihan" (Manual)
    
    SessionCompleted --> [*] : Simpan data pembakaran kalori harian<br/>& Berikan XP reward ke Migo
```

### 5.4. Alur Gamifikasi Migo Mascot & Boss Challenge Rewards
Menjelaskan bagaimana sistem mendeteksi pencapaian harian dan mingguan untuk meningkatkan evolusi asisten Migo.

```mermaid
sequenceDiagram
    autonumber
    actor User as Pengguna
    participant Session as workoutSessionProvider
    participant MigoProv as MigoNotifier (migoProvider)
    participant NutriProv as NutritionNotifier (nutritionProvider)
    participant LocalStorage as LocalStorageService

    alt Menyelesaikan Latihan Standar
        User->>Session: Selesaikan seluruh gerakan latihan
        Session->>MigoProv: Panggil `addXp(30)`
    else Menyelesaikan Tantangan Bos (Milestone Day)
        User->>Session: Kalahkan bos tantangan (selesaikan latihan khusus)
        Session->>MigoProv: Panggil `completeBossChallenge(BossChallenge)`
        MigoProv->>MigoProv: Validasi keunikan medali & pencegahan pengerjaan ganda
        MigoProv->>LocalStorage: Simpan Milestone Selesai & Unlocked Badge
        MigoProv->>NutriProv: Tambahkan Kalori Terbakar (`addBurnedCalories`)
        MigoProv->>MigoProv: Tambahkan XP Besar (misal: 150 XP)
    end
    
    Note over MigoProv: Jika total XP >= 1000,<br/>Lakukan Level Up & hitung sisa XP
    alt Naik Level & Evolusi Stage
        MigoProv->>MigoProv: Evaluasi level baru untuk evolusi stage
        Note over MigoProv: Level 1-2: Seed<br/>Level 3-4: Sprout<br/>Level 5-9: Guardian<br/>Level 10-14: Champion<br/>Level >= 15: Legend
        MigoProv->>LocalStorage: Update kemajuan tingkat Migo terbaru
    end
    
    MigoProv-->>User: Tampilkan animasi evolusi Migo & lencana baru!
```

---

## 6. Penjelasan Algoritma & Logika Bisnis Kompleks

Sistem GiziGo mengimplementasikan logika aturan bisnis (*business rules*) yang diadaptasi dari rekomendasi nutrisi ilmiah dan kebugaran:

### 6.1. Kalkulasi Kalori Personal (BMR & TDEE)
1. **Basal Metabolic Rate (BMR)** dihitung menggunakan formula standar industri **Mifflin-St Jeor**:
   $$\text{BMR}_{\text{Pria}} = (10 \times \text{Berat (kg)}) + (6.25 \times \text{Tinggi (cm)}) - (5 \times \text{Usia (tahun)}) + 5$$
   $$\text{BMR}_{\text{Wanita}} = (10 \times \text{Berat (kg)}) + (6.25 \times \text{Tinggi (cm)}) - (5 \times \text{Usia (tahun)}) - 161$$

2. **Total Daily Energy Expenditure (TDEE)** dihitung dengan mengalikan BMR terhadap faktor konstanta tingkat aktivitas fisik pengguna:
   - `sedentary`: $\text{BMR} \times 1.2$ (Jarang bergerak / tidak pernah olahraga)
   - `lightlyActive`: $\text{BMR} \times 1.375$ (Olahraga ringan 1-3 hari/minggu)
   - `moderatelyActive`: $\text{BMR} \times 1.55$ (Olahraga sedang 3-5 hari/minggu)
   - `veryActive`: $\text{BMR} \times 1.725$ (Olahraga berat 6-7 hari/minggu)
   - `extraActive`: $\text{BMR} \times 1.9$ (Olahraga sangat berat/atlet / pekerjaan fisik berat)

3. **Target Kalori yang Disesuaikan (Adjusted Calorie Target)** ditentukan berdasarkan sasaran *Fitness Goal*:
   - **Bulking**: $\text{TDEE} + 500 \text{ kcal}$ (Membangun massa otot)
   - **Cutting**: $\text{TDEE} - 500 \text{ kcal}$ (Defisit kalori untuk menurunkan lemak)
   - **Maintain**: $\text{TDEE}$ (Menjaga berat badan)
   - **Lean Body**: $\text{TDEE} - 200 \text{ kcal}$ (Defisit ringan untuk definisi otot atletis)

### 6.2. Aturan Rekomendasi Olahraga & Pembatasan Keamanan (Safety Engine)
Aplikasi GiziGo memiliki mesin rekomendasi pintar yang menjaga aspek keamanan fisik pengguna berdasarkan biometrik:
1. **Penentuan Level Kesulitan**:
   - Jika pengguna memiliki `activityLevel` = `sedentary` atau `lightlyActive`, maka sistem membatasi latihan hanya pada tingkat kesulitan `pemula` (*Beginner*).
   - Jika `activityLevel` = `moderatelyActive`, maka diberikan tingkat `menengah` (*Intermediate*).
   - Jika `activityLevel` = `veryActive` atau `extraActive`, maka diberikan tingkat `lanjutan` (*Advanced*).
2. **Filter Keamanan Usia (Age Safety Filter)**:
   - Jika pengguna berusia **di atas 40 tahun**, sistem akan membatasi (*cap*) tingkat kesulitan latihan maksimal pada tingkat **menengah** untuk menjaga keamanan persendian dan jantung, meskipun aktivitas fisiknya tercatat sangat aktif.
3. **Filter Keamanan BMI & Obesitas (BMI Low-Impact Filter)**:
   - Jika BMI pengguna berada pada kategori **Obesitas (BMI >= 30.0)** atau masuk kriteria **Age Safety Filter**, sistem secara aktif menyaring dan membuang gerakan-gerakan *high-impact* yang dapat membahayakan sendi lutut atau punggung bagian bawah.
   - Contoh: Gerakan eksplosif seperti `burpees` dan gerakan penekanan ekstrem seperti `decline push up` akan otomatis dikeluarkan dari daftar rekomendasi hari tersebut dan diganti dengan gerakan *low-impact* seperti squat terkontrol atau peregangan aktif.
4. **Pola Jadwal Mingguan Bulking Khusus (Underweight Bulking Split)**:
   - Khusus pengguna dengan **BMI < 18.5 (Kurang Berat Badan)** dan memiliki target **Bulking**, sistem akan menyusun jadwal mingguan khusus kekuatan (*strength training*) yang didominasi oleh gerakan *compound* dasar (Squat, Push Up, Glute Bridge) sebanyak 3-4 kali seminggu, membatasi latihan kardio, serta memastikan istirahat aktif yang cukup guna mencegah pemborosan energi.

### 6.3. Perlindungan Idempotensi Hadiah Gamifikasi
Untuk mencegah penyalahgunaan sistem pengerjaan klaim poin berulang (Double Claiming XP), sistem menerapkan dua aturan penyimpanan unik:
- **Daily Mission Completion**: Log pengerjaan misi harian disimpan dalam basis data menggunakan kunci komposit unik dengan pola `Tanggal_Hari_Ini:ID_Misi` (Contoh: `2026-06-15:mission_drink_water`). Sebelum XP diberikan, sistem memeriksa keberadaan kunci ini di log harian. Jika kunci sudah ada, transaksi klaim diabaikan.
- **Boss Challenge Completion**: Setiap Boss Challenge memiliki keterikatan terhadap `milestoneDay` tertentu (misal hari ke-7). Sistem mencatat daftar hari milestone yang telah selesai diselesaikan dalam bentuk array data unik. Pengerjaan berulang pada bos yang sama tidak akan melipatgandakan perolehan XP atau medali lencana.
