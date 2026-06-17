# Product Requirements Document (PRD): GiziGo

> **Version:** 1.0  
> **Last Updated:** 3 Juni 2026  
> **Platform:** Flutter (Dart) — Android & iOS  
> **Status:** Draft — Awaiting Review

---

## 1. Product Overview

### 1.1 Ringkasan Produk

**GiziGo** adalah aplikasi mobile kesehatan dan kebugaran yang dirancang untuk membantu pengguna dari segala usia dalam mengelola berat badan — baik menurunkan, menaikkan, maupun mempertahankan berat badan ideal. Aplikasi ini menggabungkan:

- **Body Analysis Engine** — Kalkulasi BMR, TDEE, dan BMI berbasis data ilmiah
- **Calorie & Nutrition Tracker** — Pencatatan kalori masuk dan keluar secara dinamis
- **Personalized Workout Recommendation** — Rekomendasi olahraga berdasarkan profil tubuh
- **Gamification System** — 60-Days Challenge, streak, dan virtual pet/avatar evolution

### 1.2 Masalah yang Diselesaikan

| Masalah | Solusi GiziGo |
|---------|---------------|
| Aplikasi fitness terasa membosankan dan kaku | Gamifikasi dengan virtual pet, streak, dan challenge |
| Pengguna tidak tahu kebutuhan kalori mereka | Kalkulasi BMR/TDEE profesional otomatis |
| Rekomendasi workout bersifat generik | Personalisasi berdasarkan somatotype, umur, aktivitas |
| Sulit mempertahankan konsistensi jangka panjang | 60-Days Challenge dengan milestone dan reward |
| Tidak ada edukasi tentang kondisi tubuh sendiri | Analisis kondisi tubuh + edukasi di tahap onboarding |

### 1.3 Value Proposition

> *"GiziGo mengubah perjalanan menjaga kesehatan menjadi petualangan yang menyenangkan — di mana setiap kalori yang dicatat dan setiap workout yang diselesaikan membuat companion virtual Anda bertumbuh bersama Anda."*

---

## 2. Objectives & Key Results (OKR)

### Objective 1: Memberikan analisis tubuh yang akurat dan edukatif
- **KR1:** 100% pengguna baru mendapatkan hasil BMR, TDEE, dan kategori BMI setelah onboarding
- **KR2:** Rekomendasi awal tersedia dalam < 3 detik setelah data diinput

### Objective 2: Meningkatkan retensi pengguna melalui gamifikasi
- **KR1:** 60% pengguna menyelesaikan minggu pertama 60-Days Challenge
- **KR2:** Rata-rata streak harian > 5 hari pada bulan pertama

### Objective 3: Menyediakan tracking nutrisi yang mudah dan akurat
- **KR1:** Pengguna dapat menambahkan makanan dalam < 30 detik
- **KR2:** Database makanan lokal Indonesia tersedia minimal 100 item

---

## 3. Target Users & User Persona

### Persona 1: "Rina" — Pekerja Kantoran yang Ingin Menurunkan BB
| Atribut | Detail |
|---------|--------|
| **Umur** | 28 tahun |
| **Somatotype** | Endomorph |
| **Goal** | Cutting — turun 8 kg dalam 3 bulan |
| **Pain Point** | Tidak tahu berapa kalori yang harus dikonsumsi, bosan dengan diet monoton |
| **Motivasi** | Ingin merasa percaya diri, butuh panduan yang jelas dan tidak membingungkan |
| **Tech Literacy** | Menengah — aktif menggunakan smartphone |

### Persona 2: "Aldi" — Mahasiswa yang Ingin Menaikkan BB
| Atribut | Detail |
|---------|--------|
| **Umur** | 21 tahun |
| **Somatotype** | Ectomorph |
| **Goal** | Bulking — naik 6 kg dalam 60 hari |
| **Pain Point** | Sudah makan banyak tapi BB tidak naik, tidak tahu strategi surplus kalori |
| **Motivasi** | Ingin badan lebih berisi, tertarik dengan gamifikasi/game |
| **Tech Literacy** | Tinggi — gamer, suka fitur interaktif |

### Persona 3: "Ibu Sari" — Ibu Rumah Tangga yang Ingin Hidup Sehat
| Atribut | Detail |
|---------|--------|
| **Umur** | 42 tahun |
| **Somatotype** | Mesomorph |
| **Goal** | Maintain — menjaga BB ideal dan pola makan sehat |
| **Pain Point** | Tidak paham soal kalori dan nutrisi, butuh panduan sederhana |
| **Motivasi** | Kesehatan keluarga, ingin memberi contoh gaya hidup sehat |
| **Tech Literacy** | Rendah-Menengah — butuh UI yang sangat intuitif |

### Persona 4: "Dimas" — Remaja Aktif yang Suka Challenge
| Atribut | Detail |
|---------|--------|
| **Umur** | 17 tahun |
| **Somatotype** | Mesomorph |
| **Goal** | Lean Body — membentuk badan atletis |
| **Pain Point** | Tidak konsisten workout, butuh motivasi visual |
| **Motivasi** | Kompetisi, achievement, visual progress |
| **Tech Literacy** | Tinggi — digital native |

---

## 4. Scope of Project

### 4.1 In-Scope (MVP)

| Kategori | Fitur |
|----------|-------|
| **Onboarding** | Input data tubuh, kalkulasi BMR/TDEE/BMI, analisis kondisi, edukasi, CTA register |
| **Authentication** | Register, Login, Session management |
| **Gamification** | 60-Days Challenge, Streak system, Virtual Pet evolution (5 stage) |
| **Calorie Tracker** | Food tracker (kalori masuk), Activity tracker (kalori keluar), Sisa kuota kalori dinamis |
| **Food Recommendation** | Rekomendasi makanan harian berdasarkan kebutuhan kalori & makro |
| **Workout Recommendation** | Rekomendasi olahraga dinamis berdasarkan profil pengguna |
| **Dashboard** | Ringkasan harian: kalori, makro, streak, companion, progress challenge |
| **Profile Management** | Edit data tubuh, update BB, riwayat perubahan |

### 4.2 Out-of-Scope (Future Iteration)

- AI Food Scanner (foto makanan → estimasi kalori)
- AI Body Scanner (foto tubuh → estimasi body fat)
- Wearable integration (Apple Health, Google Fit)
- Social features (leaderboard, community challenge)
- Premium subscription tier
- Real-time chat dengan nutritionist
- Multi-language support

---

## 5. User Journey Map

### 5.1 First-Time User Journey (Onboarding → Dashboard)

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        FIRST-TIME USER JOURNEY                         │
└─────────────────────────────────────────────────────────────────────────┘

[1] SPLASH SCREEN
 │  • Logo GiziGo + tagline
 │  • Cek auth status (belum login → lanjut ke Welcome)
 ▼
[2] WELCOME SCREEN
 │  • 2-3 slide intro: Kenapa GiziGo? Apa yang bisa dilakukan?
 │  • CTA: "Mulai Analisis Tubuhmu" 
 ▼
[3] ONBOARDING STEP 1 — Data Dasar
 │  • Input: Jenis Kelamin, Umur
 │  • Progress indicator: ■□□□□ (20%)
 ▼
[4] ONBOARDING STEP 2 — Data Tubuh
 │  • Input: Berat Badan (kg), Tinggi Badan (cm)
 │  • Progress indicator: ■■□□□ (40%)
 ▼
[5] ONBOARDING STEP 3 — Tingkat Aktivitas
 │  • Pilih: Sedentary / Lightly Active / Moderately Active / Very Active / Extra Active
 │  • Penjelasan singkat tiap level
 │  • Progress indicator: ■■■□□ (60%)
 ▼
[6] ONBOARDING STEP 4 — Somatotype (Genetik)
 │  • Pilih: Ectomorph / Mesomorph / Endomorph
 │  • Visual karakter + deskripsi tiap tipe
 │  • Progress indicator: ■■■■□ (80%)
 ▼
[7] LOADING / PROCESSING SCREEN
 │  • Animasi "Menganalisis data tubuhmu..."
 │  • Kalkulasi di background: BMI, BMR (Mifflin-St Jeor), TDEE
 ▼
[8] BODY ANALYSIS RESULT SCREEN ★
 │  ┌─────────────────────────────────────────┐
 │  │  Hasil Analisis:                        │
 │  │  • Kategori BMI (Underweight/Ideal/     │
 │  │    Overweight/Obese)                    │
 │  │  • BMR: xxxx kkal/hari                  │
 │  │  • TDEE: xxxx kkal/hari                 │
 │  │  • Rekomendasi target kalori            │
 │  │  • Edukasi singkat kondisi tubuh        │
 │  │  • Karakter animasi sesuai kondisi      │
 │  │  • Motivational message                 │
 │  └─────────────────────────────────────────┘
 │  • CTA: "Simpan Data & Mulai Program →"
 ▼
[9] REGISTER / LOGIN SCREEN
 │  • Register: Email + Password (atau Google Sign-In)
 │  • Login: untuk returning user
 │  • Data onboarding disimpan setelah auth berhasil
 ▼
[10] GOAL SELECTION SCREEN
 │  • Pilih target: Bulking / Cutting / Maintain / Lean Body
 │  • Sistem menghitung target kalori berdasarkan goal + TDEE
 ▼
[11] MAIN DASHBOARD ★
    ┌─────────────────────────────────────────┐
    │  • Daily Calorie Summary                │
    │  • Macro Progress (P/C/F)               │
    │  • 60-Days Challenge Progress           │
    │  • Streak Counter 🔥                    │
    │  • Virtual Pet/Companion                │
    │  • Quick Actions (Log Food, Workout)    │
    │  • Daily Mission                        │
    └─────────────────────────────────────────┘
```

### 5.2 Returning User Journey

```
[1] SPLASH → [2] Auth Check → [3] DASHBOARD (langsung)
                │
                ├─ Jika session valid → Dashboard
                ├─ Jika session expired → Login Screen → Dashboard
                └─ Jika onboarding belum selesai → Lanjut onboarding
```

### 5.3 Daily User Journey (Hari ke-N)

```
Buka App → Dashboard
  ├── Lihat sisa kalori hari ini
  ├── Catat Sarapan → Food Tracker → Pilih/Input Makanan → Update kalori
  ├── Catat Makan Siang → Food Tracker → Update kalori
  ├── Catat Makan Malam → Food Tracker → Update kalori
  ├── Catat Aktivitas/Workout → Activity Tracker → Burned Calories
  ├── Cek rekomendasi makanan untuk sisa kuota kalori
  ├── Cek rekomendasi workout hari ini
  ├── Lihat companion → companion bereaksi sesuai progress
  ├── Complete daily check-in → Streak +1
  └── Lihat progress 60-Days Challenge
```

---

## 6. Arsitektur Fitur & Struktur Menu

### 6.1 Feature Architecture (High-Level)

```
GiziGo App
│
├── 🚀 Onboarding Module
│   ├── Welcome/Intro Slides
│   ├── Data Collection (4 steps)
│   ├── Body Analysis Engine
│   │   ├── BMI Calculator
│   │   ├── BMR Calculator (Mifflin-St Jeor)
│   │   └── TDEE Calculator
│   ├── Result & Education Screen
│   └── CTA → Auth Gate
│
├── 🔐 Authentication Module
│   ├── Email/Password Register
│   ├── Email/Password Login
│   ├── Google Sign-In
│   └── Session Management
│
├── 📊 Dashboard Module
│   ├── Daily Calorie Summary Card
│   ├── Macro Progress Card (Protein/Carbs/Fat)
│   ├── Streak Fire Card
│   ├── 60-Days Challenge Progress Card
│   ├── Virtual Pet/Companion Card
│   ├── Daily Mission Card
│   ├── Quick Action Buttons
│   └── Motivational Quote
│
├── 🍽️ Calorie Tracker Module
│   ├── Food Tracker (Kalori Masuk)
│   │   ├── Food Database Search
│   │   ├── Manual Food Entry
│   │   ├── Portion Input (gram/porsi)
│   │   ├── Meal Categories (Sarapan/Siang/Malam/Snack)
│   │   └── Daily Food Log
│   ├── Activity Tracker (Kalori Keluar)
│   │   ├── Exercise Database
│   │   ├── Duration & Intensity Input
│   │   └── Burned Calories Calculation
│   ├── Dynamic Calorie Calculator
│   │   ├── Target kalori harian (dari TDEE + goal)
│   │   ├── Kalori dikonsumsi (sum food log)
│   │   ├── Kalori terbakar (sum activity)
│   │   └── Sisa kuota = Target - Consumed + Burned
│   └── Food Recommendation Engine
│       ├── Sisa kalori → Rekomendasi makanan yang cocok
│       └── Macro balancing → Saran pemenuhan protein/carbs/fat
│
├── 🏋️ Workout Module
│   ├── Personalized Workout Plan
│   │   ├── Berdasarkan Somatotype
│   │   ├── Berdasarkan Goal (Bulk/Cut/Maintain/Lean)
│   │   ├── Berdasarkan Umur & Aktivitas
│   │   └── Berdasarkan Level (Pemula/Menengah/Lanjut)
│   ├── Workout Database
│   │   ├── Kategori: Strength/Cardio/Flexibility/HIIT
│   │   ├── Detail: Nama, durasi, kalori terbakar, otot target
│   │   └── Visual guide (deskripsi gerakan)
│   └── Workout Log & Completion Tracking
│
├── 🎮 Gamification Module
│   ├── 60-Days Challenge
│   │   ├── Program setup (goal-based)
│   │   ├── Daily target checklist
│   │   ├── Progress bar (hari ke-X dari 60)
│   │   ├── Weekly milestone
│   │   └── Completion reward
│   ├── Streak System
│   │   ├── Daily check-in / target completion
│   │   ├── Streak counter & fire icon
│   │   ├── Streak protection (freeze 1x/minggu)
│   │   └── Celebration animation
│   └── Virtual Pet / Avatar System
│       ├── Stage 1: Tiny Creature (Level 1-12)
│       ├── Stage 2: Young Warrior (Level 13-24)
│       ├── Stage 3: Armored Fighter (Level 25-36)
│       ├── Stage 4: Elite Knight (Level 37-48)
│       ├── Stage 5: Legendary Guardian (Level 49-60)
│       ├── XP earned from: streak, food log, workout, challenge
│       ├── Mood system (happy/sad/excited)
│       └── Motivational dialogue
│
├── 👤 Profile Module
│   ├── View/Edit data tubuh
│   ├── Update berat badan (log berkala)
│   ├── Riwayat perubahan BB (chart)
│   ├── Goal management
│   └── App settings
│
└── 📚 Education Module (Embedded)
    ├── Tips nutrisi kontekstual
    ├── Penjelasan BMR/TDEE/BMI
    ├── Panduan somatotype
    └── Health disclaimer
```

### 6.2 Struktur Menu Utama (Bottom Navigation)

```
┌──────────────────────────────────────────────────────┐
│                    BOTTOM NAV BAR                     │
├──────────┬──────────┬──────────┬──────────┬──────────┤
│  🏠 Home │ 🍽️ Nutri │ 🏋️ Train │ 🐾 Buddy │ 👤 Me   │
│Dashboard │ Tracker  │ Workout  │ Pet/Game │ Profile  │
└──────────┴──────────┴──────────┴──────────┴──────────┘
```

**Tab 1: HOME (Dashboard)** — Ringkasan harian, streak, challenge progress, quick actions

**Tab 2: NUTRITION (Calorie Tracker)** — Daily Food Log, Add Food, Activity/Burned Calories, Macro Chart, Food Recommendations

**Tab 3: TRAINING (Workout)** — Today's Workout Plan, Workout Library, Workout Log, Progress Stats

**Tab 4: BUDDY (Gamification)** — Virtual Pet/Avatar, 60-Days Challenge Dashboard, Streak Detail, Daily Missions, Achievements

**Tab 5: ME (Profile)** — Profile Data, Weight History Chart, Goal Settings, App Settings, Logout

---

## 7. Formula & Kalkulasi

### 7.1 BMI (Body Mass Index)
```
BMI = Berat Badan (kg) / (Tinggi Badan (m))²
```
| Kategori | BMI Range |
|----------|-----------|
| Underweight | < 18.5 |
| Normal/Ideal | 18.5 – 24.9 |
| Overweight | 25.0 – 29.9 |
| Obese | ≥ 30.0 |

### 7.2 BMR — Mifflin-St Jeor Equation
```
Laki-laki : BMR = (10 × BB_kg) + (6.25 × TB_cm) - (5 × Umur) + 5
Perempuan : BMR = (10 × BB_kg) + (6.25 × TB_cm) - (5 × Umur) - 161
```

### 7.3 TDEE (Total Daily Energy Expenditure)
```
TDEE = BMR × Activity Multiplier
```
| Tingkat Aktivitas | Multiplier | Deskripsi |
|-------------------|------------|-----------|
| Sedentary | 1.2 | Tidak berolahraga, kerja kantoran |
| Lightly Active | 1.375 | Olahraga ringan 1-3 hari/minggu |
| Moderately Active | 1.55 | Olahraga sedang 3-5 hari/minggu |
| Very Active | 1.725 | Olahraga berat 6-7 hari/minggu |
| Extra Active | 1.9 | Atlet / pekerjaan fisik sangat berat |

### 7.4 Target Kalori Berdasarkan Goal
| Goal | Formula | Keterangan |
|------|---------|------------|
| Bulking | TDEE + 300~500 kkal | Surplus kalori |
| Cutting | TDEE - 300~500 kkal | Defisit kalori |
| Maintain | TDEE | Balance |
| Lean Body | TDEE - 200~300 kkal | Mild deficit + high protein |

### 7.5 Distribusi Makronutrisi
| Goal | Protein | Carbs | Fat |
|------|---------|-------|-----|
| Bulking | 25% | 50% | 25% |
| Cutting | 35% | 40% | 25% |
| Maintain | 30% | 45% | 25% |
| Lean Body | 35% | 35% | 30% |

### 7.6 Somatotype Adjustment
| Somatotype | Kalori Adjustment | Workout Focus |
|------------|-------------------|---------------|
| Ectomorph | +10% surplus ekstra | Compound movements, less cardio |
| Mesomorph | Standard | Balanced strength + cardio |
| Endomorph | -10% defisit ekstra | More cardio, moderate strength |

### 7.7 Dynamic Calorie Balance (Real-time)
```
Sisa Kuota = Target Harian - Σ(Kalori Masuk) + Σ(Kalori Terbakar Aktivitas)
```

---

## 8. Virtual Pet / Avatar Evolution System

### 8.1 Level & Evolution Stages

| Stage | Nama | Level Range | XP Required | Visual |
|-------|------|-------------|-------------|--------|
| 1 | Tiny Creature | 1-12 | 0-600 | Makhluk kecil, lucu, polos |
| 2 | Young Warrior | 13-24 | 601-1800 | Mulai berdiri tegak, armor ringan |
| 3 | Armored Fighter | 25-36 | 1801-3600 | Armor lengkap, senjata kecil |
| 4 | Elite Knight | 37-48 | 3601-6000 | Full plate armor, cape, aura |
| 5 | Legendary Guardian | 49-60 | 6001-9000 | Final form, wings/crown, efek epic |

### 8.2 XP Earning System

| Aktivitas | XP Earned |
|-----------|-----------|
| Daily check-in | +10 XP |
| Log makanan (per meal) | +15 XP |
| Memenuhi target kalori harian | +25 XP |
| Menyelesaikan workout | +30 XP |
| Streak milestone (7/14/30 hari) | +50/+100/+200 XP |
| Challenge daily target complete | +20 XP |
| Weekly milestone complete | +75 XP |

---

## 9. 60-Days Challenge System

### 9.1 Daily Checklist (Contoh)
- Catat semua meal hari ini
- Penuhi target kalori (±10% tolerance)
- Penuhi target protein minimal 80%
- Selesaikan 1 sesi workout
- Minum air minimal 2L (self-report)

### 9.2 Milestone Timeline
| Hari | Milestone | Reward |
|------|-----------|--------|
| 7 | Week 1 Complete | Badge + 50 XP |
| 14 | Two Weeks Strong | Badge + 100 XP |
| 30 | Halfway Hero | Badge + 200 XP + Companion Item |
| 45 | Three Quarter Legend | Badge + 150 XP |
| 60 | Challenge Champion | Badge + 500 XP + Evolution Boost |

---

## 10. Health & Safety Disclaimer

**GiziGo WAJIB menampilkan disclaimer berikut:**
- Semua rekomendasi bersifat **panduan umum**, bukan resep medis
- Pengguna dengan kondisi kesehatan khusus **wajib konsultasi dokter**
- Aplikasi **dilarang keras** melakukan body shaming
- Bahasa dan visual harus selalu **positif, mendukung, dan memotivasi**
- Tidak mempromosikan diet ekstrem atau berbahaya

---

## 11. Acceptance Criteria (MVP)

| # | Kriteria |
|---|----------|
| 1 | User baru dapat menyelesaikan seluruh onboarding flow (4 step) |
| 2 | BMI, BMR, TDEE dihitung akurat setelah input data |
| 3 | Hasil analisis tubuh tampil dengan kategori dan edukasi yang benar |
| 4 | User dapat register/login dan data onboarding tersimpan |
| 5 | Dashboard menampilkan semua card utama |
| 6 | User dapat menambah makanan dan kalori harian terupdate |
| 7 | User dapat mencatat aktivitas dan burned calories terupdate |
| 8 | Sisa kuota kalori berubah dinamis berdasarkan input |
| 9 | Rekomendasi makanan muncul berdasarkan sisa kuota |
| 10 | Rekomendasi workout sesuai dengan profil pengguna |
| 11 | Streak bertambah saat daily target terpenuhi |
| 12 | Virtual pet menampilkan stage yang benar sesuai XP |
| 13 | 60-Days Challenge progress tertrack dengan benar |
| 14 | UI konsisten, modern, responsive, dan premium |
| 15 | `flutter analyze` bersih tanpa error |
