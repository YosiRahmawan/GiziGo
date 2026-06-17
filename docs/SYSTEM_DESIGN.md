# System Design Document: GiziGo

> **Version:** 1.0  
> **Last Updated:** 3 Juni 2026  
> **Platform:** Flutter (Dart)  
> **Status:** Draft

---

## 1. Rekomendasi State Management

### 1.1 Pilihan: flutter_bloc (Bloc/Cubit)

**Alasan pemilihan Bloc untuk GiziGo:**

| Kriteria | Bloc | Riverpod | GetX |
|----------|------|----------|------|
| Predictability | ★★★★★ | ★★★★ | ★★★ |
| Testability | ★★★★★ | ★★★★ | ★★ |
| Scalability | ★★★★★ | ★★★★ | ★★★ |
| Learning Curve | ★★★ | ★★★ | ★★★★★ |
| Community & Docs | ★★★★★ | ★★★★ | ★★★★ |
| Separation of Concerns | ★★★★★ | ★★★★ | ★★ |
| Debugging (DevTools) | ★★★★★ | ★★★ | ★★ |

**Kesimpulan:** Bloc dipilih karena:
1. **Unidirectional data flow** — Event → Bloc → State, mudah di-trace dan debug
2. **Strict separation** — UI tidak pernah menyentuh business logic secara langsung
3. **Excellent testability** — Setiap Bloc/Cubit bisa ditest secara independen
4. **Proven at scale** — Cocok untuk aplikasi dengan banyak fitur seperti GiziGo
5. **Great DevTools** — Bloc observer dan time-travel debugging

### 1.2 Arsitektur Bloc per Modul

```
┌─────────────────────────────────────────────────────────────┐
│                      BLOC ARCHITECTURE                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Onboarding Module                                          │
│  └── OnboardingCubit — Manages multi-step form state        │
│                                                              │
│  Auth Module                                                │
│  └── AuthBloc — Login/Register/Session state                │
│                                                              │
│  Dashboard Module                                           │
│  └── DashboardCubit — Aggregates daily summary data         │
│                                                              │
│  Calorie Module                                             │
│  ├── CalorieTrackerBloc — Food log CRUD, daily totals       │
│  ├── FoodSearchCubit — Search & filter food database        │
│  └── ActivityTrackerCubit — Burned calories tracking        │
│                                                              │
│  Workout Module                                             │
│  ├── WorkoutPlanCubit — Personalized plan generation        │
│  └── WorkoutLogBloc — Workout completion tracking           │
│                                                              │
│  Gamification Module                                        │
│  ├── StreakCubit — Daily streak calculation                  │
│  ├── ChallengeCubit — 60-day challenge progress             │
│  └── CompanionBloc — XP, level, evolution, mood             │
│                                                              │
│  Profile Module                                             │
│  └── ProfileCubit — User data, weight history               │
│                                                              │
│  Global / Cross-cutting                                     │
│  ├── ThemeCubit — Dark/Light mode toggle                    │
│  └── NavigationCubit — Bottom nav state                     │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

### 1.3 Kapan Pakai Bloc vs Cubit

| Gunakan **Bloc** (Event-driven) | Gunakan **Cubit** (Function-based) |
|---|---|
| CalorieTrackerBloc — banyak event berbeda (add, edit, delete food) | OnboardingCubit — simple state updates per step |
| AuthBloc — login, register, logout events | DashboardCubit — aggregate dan display data |
| CompanionBloc — complex XP calculation, evolution triggers | FoodSearchCubit — simple search query |
| WorkoutLogBloc — start, complete, skip workout events | StreakCubit — calculate streak count |

---

## 2. Rekomendasi Database & Data Layer

### 2.1 Arsitektur Data Layer

```
┌─────────────────────────────────────────────────┐
│                   UI LAYER                       │
│         (Screens, Widgets, Pages)                │
└──────────────────┬──────────────────────────────┘
                   │ State (Bloc/Cubit)
┌──────────────────▼──────────────────────────────┐
│              BUSINESS LOGIC LAYER                │
│         (Bloc, Cubit, Use Cases)                 │
└──────────────────┬──────────────────────────────┘
                   │ Repository Interface
┌──────────────────▼──────────────────────────────┐
│              REPOSITORY LAYER                    │
│    (Abstract interface + Implementation)         │
│    UserRepository, CalorieRepository, etc.       │
└──────────────────┬──────────────────────────────┘
                   │
        ┌──────────┴──────────┐
        ▼                     ▼
┌───────────────┐    ┌───────────────┐
│  LOCAL DATA   │    │  REMOTE DATA  │
│   SOURCE      │    │   SOURCE      │
│               │    │               │
│  • SQLite     │    │  • Firebase   │
│    (sqflite)  │    │    Firestore  │
│  • Hive       │    │  • REST API   │
│    (prefs)    │    │    (future)   │
└───────────────┘    └───────────────┘
```

### 2.2 Database Technology Stack

| Layer | Teknologi | Fungsi |
|-------|-----------|--------|
| **Primary DB (Structured)** | `sqflite` | Data terstruktur: food logs, workout logs, weight history |
| **Key-Value Store** | `shared_preferences` | Settings, onboarding status, theme preference, cached calculations |
| **Auth & Cloud Sync** | `Firebase Auth + Firestore` | Authentication, user profile cloud backup, future sync |
| **Local Cache** | `Hive` (opsional) | Fast read cache untuk food database, workout database |

### 2.3 Alasan Pemilihan

**SQLite (sqflite) sebagai Primary DB:**
- Relational data model cocok untuk tracking data (food logs, workout logs)
- Support complex queries (SUM kalori per hari, filter by date range)
- Mature dan stable di Flutter ecosystem
- Mudah migrasi ke backend SQL nanti

**Firebase Firestore untuk Cloud:**
- Real-time sync saat online
- User profile backup otomatis
- Scalable tanpa manage server sendiri
- Sudah ada di pubspec (project EvoFit sebelumnya)

---

## 3. Rancangan Folder Structure

```
lib/
├── main.dart                          # App entry, theme, routing
├── app.dart                           # MaterialApp configuration
├── firebase_options.dart              # Firebase config
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # Color palette
│   │   ├── app_spacing.dart           # Spacing constants
│   │   ├── app_typography.dart        # Text styles
│   │   ├── app_assets.dart            # Asset paths
│   │   └── app_strings.dart           # Static strings
│   ├── theme/
│   │   ├── app_theme.dart             # ThemeData light/dark
│   │   └── theme_cubit.dart           # Theme state
│   ├── utils/
│   │   ├── validators.dart            # Input validation
│   │   ├── calculators.dart           # BMI, BMR, TDEE formulas
│   │   ├── date_utils.dart            # Date helpers
│   │   └── extensions.dart            # Dart extensions
│   ├── widgets/
│   │   ├── app_button.dart            # Reusable button
│   │   ├── app_card.dart              # Reusable card
│   │   ├── app_input.dart             # Reusable text field
│   │   ├── app_progress_bar.dart      # Progress indicator
│   │   ├── section_header.dart        # Section title widget
│   │   └── loading_overlay.dart       # Loading state
│   └── router/
│       └── app_router.dart            # Route definitions
│
├── data/
│   ├── local/
│   │   ├── database_helper.dart       # SQLite setup & migrations
│   │   ├── food_local_data.dart       # Dummy food database
│   │   ├── workout_local_data.dart    # Dummy workout database
│   │   └── prefs_helper.dart          # SharedPreferences wrapper
│   ├── remote/
│   │   ├── firebase_auth_service.dart # Firebase auth calls
│   │   └── firestore_service.dart     # Firestore CRUD
│   └── repositories/
│       ├── auth_repository.dart
│       ├── user_repository.dart
│       ├── calorie_repository.dart
│       ├── workout_repository.dart
│       ├── streak_repository.dart
│       └── companion_repository.dart
│
├── models/
│   ├── user_model.dart
│   ├── body_analysis_model.dart
│   ├── food_model.dart
│   ├── food_log_model.dart
│   ├── activity_log_model.dart
│   ├── workout_model.dart
│   ├── workout_log_model.dart
│   ├── streak_model.dart
│   ├── challenge_model.dart
│   ├── companion_model.dart
│   ├── daily_mission_model.dart
│   └── macro_model.dart
│
└── features/
    ├── onboarding/
    │   ├── cubit/
    │   │   ├── onboarding_cubit.dart
    │   │   └── onboarding_state.dart
    │   ├── screens/
    │   │   ├── welcome_screen.dart
    │   │   ├── onboarding_basic_screen.dart
    │   │   ├── onboarding_body_screen.dart
    │   │   ├── onboarding_activity_screen.dart
    │   │   ├── onboarding_somatotype_screen.dart
    │   │   └── body_analysis_result_screen.dart
    │   └── widgets/
    │       ├── progress_stepper.dart
    │       ├── body_type_card.dart
    │       └── analysis_character.dart
    │
    ├── auth/
    │   ├── bloc/
    │   │   ├── auth_bloc.dart
    │   │   ├── auth_event.dart
    │   │   └── auth_state.dart
    │   ├── screens/
    │   │   ├── login_screen.dart
    │   │   └── register_screen.dart
    │   └── widgets/
    │       └── social_login_button.dart
    │
    ├── dashboard/
    │   ├── cubit/
    │   │   ├── dashboard_cubit.dart
    │   │   └── dashboard_state.dart
    │   ├── screens/
    │   │   └── dashboard_screen.dart
    │   └── widgets/
    │       ├── calorie_summary_card.dart
    │       ├── macro_progress_card.dart
    │       ├── streak_card.dart
    │       ├── challenge_progress_card.dart
    │       ├── companion_card.dart
    │       ├── daily_mission_card.dart
    │       └── quick_action_buttons.dart
    │
    ├── calorie/
    │   ├── bloc/
    │   │   ├── calorie_tracker_bloc.dart
    │   │   ├── calorie_tracker_event.dart
    │   │   └── calorie_tracker_state.dart
    │   ├── cubit/
    │   │   └── food_search_cubit.dart
    │   ├── screens/
    │   │   ├── calorie_tracker_screen.dart
    │   │   ├── add_food_screen.dart
    │   │   ├── manual_food_screen.dart
    │   │   └── food_recommendation_screen.dart
    │   └── widgets/
    │       ├── meal_section.dart
    │       ├── food_item_card.dart
    │       ├── calorie_gauge.dart
    │       └── macro_bar_chart.dart
    │
    ├── workout/
    │   ├── cubit/
    │   │   ├── workout_plan_cubit.dart
    │   │   └── workout_log_cubit.dart
    │   ├── screens/
    │   │   ├── workout_screen.dart
    │   │   ├── workout_detail_screen.dart
    │   │   └── workout_library_screen.dart
    │   └── widgets/
    │       ├── workout_card.dart
    │       └── exercise_item.dart
    │
    ├── gamification/
    │   ├── cubit/
    │   │   ├── streak_cubit.dart
    │   │   ├── challenge_cubit.dart
    │   │   └── companion_cubit.dart
    │   ├── screens/
    │   │   ├── buddy_screen.dart
    │   │   ├── challenge_screen.dart
    │   │   └── streak_detail_screen.dart
    │   └── widgets/
    │       ├── companion_avatar.dart
    │       ├── companion_dialogue.dart
    │       ├── streak_fire_widget.dart
    │       ├── challenge_timeline.dart
    │       └── xp_progress_bar.dart
    │
    └── profile/
        ├── cubit/
        │   ├── profile_cubit.dart
        │   └── profile_state.dart
        ├── screens/
        │   ├── profile_screen.dart
        │   └── weight_history_screen.dart
        └── widgets/
            ├── profile_header.dart
            └── weight_chart.dart
```

---

## 4. Rancangan Skema Database

### 4.1 Entity Relationship Diagram

```mermaid
erDiagram
    USER ||--o{ FOOD_LOG : records
    USER ||--o{ ACTIVITY_LOG : records
    USER ||--o{ WORKOUT_LOG : completes
    USER ||--o{ WEIGHT_HISTORY : tracks
    USER ||--|| COMPANION : owns
    USER ||--|| STREAK : has
    USER ||--o| CHALLENGE : participates
    CHALLENGE ||--o{ CHALLENGE_DAY : contains
    CHALLENGE ||--o{ MILESTONE : has
    FOOD_LOG }o--|| FOOD : references
    WORKOUT_LOG }o--|| WORKOUT : references

    USER {
        string id PK
        string email
        string name
        int age
        string gender
        double height_cm
        double weight_kg
        string activity_level
        string somatotype
        string goal
        double bmr
        double tdee
        double target_calories
        double target_protein_g
        double target_carbs_g
        double target_fat_g
        string bmi_category
        double bmi_value
        datetime created_at
        datetime updated_at
    }

    FOOD {
        string id PK
        string name
        string category
        double calories_per_100g
        double protein_per_100g
        double carbs_per_100g
        double fat_per_100g
        double default_serving_g
        string serving_unit
        bool is_custom
    }

    FOOD_LOG {
        string id PK
        string user_id FK
        string food_id FK
        double serving_g
        double calories
        double protein
        double carbs
        double fat
        string meal_type
        date log_date
        datetime created_at
    }

    ACTIVITY_LOG {
        string id PK
        string user_id FK
        string activity_name
        int duration_minutes
        string intensity
        double calories_burned
        date log_date
        datetime created_at
    }

    WORKOUT {
        string id PK
        string name
        string category
        string target_muscle
        string difficulty
        int duration_minutes
        double est_calories_burned
        string description
        string somatotype_fit
        string goal_fit
    }

    WORKOUT_LOG {
        string id PK
        string user_id FK
        string workout_id FK
        date log_date
        bool completed
        int actual_duration_min
        double calories_burned
        int xp_earned
        datetime created_at
    }

    WEIGHT_HISTORY {
        string id PK
        string user_id FK
        double weight_kg
        date recorded_date
        string note
    }

    COMPANION {
        string id PK
        string user_id FK
        string name
        int level
        int total_xp
        int current_stage
        string mood
        datetime last_interaction
        datetime created_at
    }

    STREAK {
        string id PK
        string user_id FK
        int current_streak
        int longest_streak
        date last_active_date
        int freeze_remaining
        datetime updated_at
    }

    CHALLENGE {
        string id PK
        string user_id FK
        string challenge_type
        string goal
        int total_days
        int current_day
        double start_weight
        double target_weight
        date start_date
        date end_date
        string status
        datetime created_at
    }

    CHALLENGE_DAY {
        string id PK
        string challenge_id FK
        int day_number
        date day_date
        bool food_logged
        bool calorie_target_met
        bool protein_target_met
        bool workout_done
        bool water_logged
        int xp_earned
        bool completed
    }

    MILESTONE {
        string id PK
        string challenge_id FK
        int day_target
        string title
        string description
        int xp_reward
        bool achieved
        date achieved_date
    }
```

### 4.2 Tabel Detail — SQLite Schema

#### users
```sql
CREATE TABLE users (
  id TEXT PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  age INTEGER NOT NULL,
  gender TEXT NOT NULL CHECK(gender IN ('male', 'female')),
  height_cm REAL NOT NULL,
  weight_kg REAL NOT NULL,
  activity_level TEXT NOT NULL,
  somatotype TEXT NOT NULL CHECK(somatotype IN ('ectomorph', 'mesomorph', 'endomorph')),
  goal TEXT NOT NULL CHECK(goal IN ('bulking', 'cutting', 'maintain', 'lean_body')),
  bmr REAL NOT NULL,
  tdee REAL NOT NULL,
  target_calories REAL NOT NULL,
  target_protein_g REAL NOT NULL,
  target_carbs_g REAL NOT NULL,
  target_fat_g REAL NOT NULL,
  bmi_category TEXT NOT NULL,
  bmi_value REAL NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);
```

#### foods
```sql
CREATE TABLE foods (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  calories_per_100g REAL NOT NULL,
  protein_per_100g REAL NOT NULL,
  carbs_per_100g REAL NOT NULL,
  fat_per_100g REAL NOT NULL,
  default_serving_g REAL NOT NULL DEFAULT 100,
  serving_unit TEXT NOT NULL DEFAULT 'gram',
  is_custom INTEGER NOT NULL DEFAULT 0
);
```

#### food_logs
```sql
CREATE TABLE food_logs (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  food_id TEXT NOT NULL,
  serving_g REAL NOT NULL,
  calories REAL NOT NULL,
  protein REAL NOT NULL,
  carbs REAL NOT NULL,
  fat REAL NOT NULL,
  meal_type TEXT NOT NULL CHECK(meal_type IN ('breakfast','lunch','dinner','snack')),
  log_date TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (food_id) REFERENCES foods(id)
);
```

#### activity_logs
```sql
CREATE TABLE activity_logs (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  activity_name TEXT NOT NULL,
  duration_minutes INTEGER NOT NULL,
  intensity TEXT NOT NULL CHECK(intensity IN ('light','moderate','intense')),
  calories_burned REAL NOT NULL,
  log_date TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### workouts
```sql
CREATE TABLE workouts (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL CHECK(category IN ('strength','cardio','flexibility','hiit')),
  target_muscle TEXT NOT NULL,
  difficulty TEXT NOT NULL CHECK(difficulty IN ('beginner','intermediate','advanced')),
  duration_minutes INTEGER NOT NULL,
  est_calories_burned REAL NOT NULL,
  description TEXT,
  somatotype_fit TEXT,
  goal_fit TEXT
);
```

#### workout_logs
```sql
CREATE TABLE workout_logs (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  workout_id TEXT NOT NULL,
  log_date TEXT NOT NULL,
  completed INTEGER NOT NULL DEFAULT 0,
  actual_duration_min INTEGER,
  calories_burned REAL,
  xp_earned INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (workout_id) REFERENCES workouts(id)
);
```

#### weight_history
```sql
CREATE TABLE weight_history (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  weight_kg REAL NOT NULL,
  recorded_date TEXT NOT NULL,
  note TEXT,
  FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### companions
```sql
CREATE TABLE companions (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL DEFAULT 'Buddy',
  level INTEGER NOT NULL DEFAULT 1,
  total_xp INTEGER NOT NULL DEFAULT 0,
  current_stage INTEGER NOT NULL DEFAULT 1,
  mood TEXT NOT NULL DEFAULT 'neutral',
  last_interaction TEXT,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### streaks
```sql
CREATE TABLE streaks (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL UNIQUE,
  current_streak INTEGER NOT NULL DEFAULT 0,
  longest_streak INTEGER NOT NULL DEFAULT 0,
  last_active_date TEXT,
  freeze_remaining INTEGER NOT NULL DEFAULT 1,
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### challenges
```sql
CREATE TABLE challenges (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  challenge_type TEXT NOT NULL,
  goal TEXT NOT NULL,
  total_days INTEGER NOT NULL DEFAULT 60,
  current_day INTEGER NOT NULL DEFAULT 0,
  start_weight REAL,
  target_weight REAL,
  start_date TEXT NOT NULL,
  end_date TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active',
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);
```

#### challenge_days
```sql
CREATE TABLE challenge_days (
  id TEXT PRIMARY KEY,
  challenge_id TEXT NOT NULL,
  day_number INTEGER NOT NULL,
  day_date TEXT NOT NULL,
  food_logged INTEGER NOT NULL DEFAULT 0,
  calorie_target_met INTEGER NOT NULL DEFAULT 0,
  protein_target_met INTEGER NOT NULL DEFAULT 0,
  workout_done INTEGER NOT NULL DEFAULT 0,
  water_logged INTEGER NOT NULL DEFAULT 0,
  xp_earned INTEGER NOT NULL DEFAULT 0,
  completed INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (challenge_id) REFERENCES challenges(id)
);
```

#### milestones
```sql
CREATE TABLE milestones (
  id TEXT PRIMARY KEY,
  challenge_id TEXT NOT NULL,
  day_target INTEGER NOT NULL,
  title TEXT NOT NULL,
  description TEXT,
  xp_reward INTEGER NOT NULL DEFAULT 0,
  achieved INTEGER NOT NULL DEFAULT 0,
  achieved_date TEXT,
  FOREIGN KEY (challenge_id) REFERENCES challenges(id)
);
```

---

## 5. Recommended Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_bloc: ^9.0.0
  equatable: ^2.0.7
  
  # Database
  sqflite: ^2.4.0
  path: ^1.9.0
  shared_preferences: ^2.3.0
  
  # Firebase
  firebase_core: ^4.9.0
  firebase_auth: ^6.5.1
  cloud_firestore: ^6.4.1
  google_sign_in: ^7.2.0
  
  # UI & Animation
  flutter_animate: ^4.5.2
  fl_chart: ^0.70.0
  percent_indicator: ^4.2.3
  
  # Utilities
  intl: ^0.20.0
  uuid: ^4.5.1
  
dev_dependencies:
  flutter_test:
    sdk: flutter
  bloc_test: ^10.0.0
  mocktail: ^1.0.4
  flutter_lints: ^6.0.0
```

---

## 6. Development Phases

### Phase 1: Foundation (Minggu 1)
- Setup theme system (colors, typography, spacing)
- Setup folder structure
- Build reusable widgets (button, card, input, progress bar)
- Setup routing (go_router atau Navigator 2.0)
- Setup Bloc infrastructure

### Phase 2: Onboarding & Analysis (Minggu 2-3)
- Welcome screen
- 4-step onboarding flow
- BMI/BMR/TDEE calculator service
- Body analysis result screen
- Onboarding data persistence

### Phase 3: Auth & Profile (Minggu 3-4)
- Login/Register screens
- Firebase Auth integration
- Profile creation from onboarding data
- Goal selection screen

### Phase 4: Dashboard (Minggu 4-5)
- Dashboard layout & cards
- Daily calorie summary
- Macro progress visualization
- Quick action buttons
- Streak display
- Companion mini-card

### Phase 5: Calorie Tracker (Minggu 5-7)
- Food database (local dummy → 100+ items Indonesia)
- Add food flow (search, select, portion)
- Manual food entry
- Daily food log with meal categories
- Activity/burned calories tracker
- Dynamic calorie balance calculation
- Food recommendation engine

### Phase 6: Workout Module (Minggu 7-8)
- Workout database (categorized)
- Personalized plan generation
- Workout logging & completion
- Workout-to-calorie-burned sync

### Phase 7: Gamification (Minggu 8-10)
- Streak system (logic + celebration animation)
- 60-Days Challenge (setup, daily tracking, milestones)
- Virtual Pet/Avatar (XP, levels, evolution stages, mood)
- Daily missions
- Achievement badges

### Phase 8: Polish & Testing (Minggu 10-12)
- UI polish & animation refinement
- Unit tests (calculators, blocs)
- Integration tests
- Performance optimization
- Health disclaimer implementation
- `flutter analyze` cleanup

---

## 7. Screen List Summary

| # | Screen | Module | Priority |
|---|--------|--------|----------|
| 1 | SplashScreen | Core | P0 |
| 2 | WelcomeScreen | Onboarding | P0 |
| 3 | OnboardingBasicScreen | Onboarding | P0 |
| 4 | OnboardingBodyScreen | Onboarding | P0 |
| 5 | OnboardingActivityScreen | Onboarding | P0 |
| 6 | OnboardingSomatotypeScreen | Onboarding | P0 |
| 7 | BodyAnalysisResultScreen | Onboarding | P0 |
| 8 | LoginScreen | Auth | P0 |
| 9 | RegisterScreen | Auth | P0 |
| 10 | GoalSelectionScreen | Onboarding | P0 |
| 11 | DashboardScreen | Dashboard | P0 |
| 12 | CalorieTrackerScreen | Calorie | P1 |
| 13 | AddFoodScreen | Calorie | P1 |
| 14 | ManualFoodScreen | Calorie | P1 |
| 15 | FoodRecommendationScreen | Calorie | P1 |
| 16 | WorkoutScreen | Workout | P1 |
| 17 | WorkoutDetailScreen | Workout | P2 |
| 18 | WorkoutLibraryScreen | Workout | P2 |
| 19 | BuddyScreen | Gamification | P1 |
| 20 | ChallengeScreen | Gamification | P1 |
| 21 | StreakDetailScreen | Gamification | P2 |
| 22 | ProfileScreen | Profile | P1 |
| 23 | WeightHistoryScreen | Profile | P2 |
