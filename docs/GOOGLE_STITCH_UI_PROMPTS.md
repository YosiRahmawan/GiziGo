# GiziGo — Google Stitch UI/UX Design Prompts

> **Version:** 1.0 | **Updated:** 3 Juni 2026 | **Platform:** Flutter Mobile

---

## A. Brand Direction

| Attribute | Detail |
|-----------|--------|
| **App Name** | GiziGo |
| **Type** | Mobile health, calorie tracker, workout recommendation, 60-days challenge, gamified transformation |
| **Target** | General public, all ages, beginner to intermediate |
| **Style** | Modern minimalist, clean premium UI, soft green aesthetic, rounded cards, friendly |
| **Vibe** | Healthy, light, friendly, non-intimidating, premium, modern |
| **Tagline** | "Evolusi Sehatmu Dimulai di Sini" |

---

## B. Design System

### B.1 Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| `background` | `#F8FAFC` | App background, page bg |
| `surface` | `#FFFFFF` | Cards, sheets, modals |
| `primary` | `#84CC16` | Primary buttons, active states, accent |
| `primary-light` | `#F7FEE7` | Pale green surface, highlights, tags |
| `primary-dark` | `#65A30D` | Pressed state, emphasis |
| `text-primary` | `#0F172A` | Headings, body text |
| `text-secondary` | `#64748B` | Subtitles, captions, hints |
| `text-tertiary` | `#94A3B8` | Disabled, placeholder |
| `border` | `#E2E8F0` | Card borders, dividers |
| `success` | `#22C55E` | Positive indicators, streak active |
| `warning` | `#FACC15` | Warnings, attention badges |
| `error` | `#EF4444` | Errors, streak broken, danger |
| `info` | `#3B82F6` | Info badges, tips |

### B.2 Typography

| Element | Font | Size | Weight | Color |
|---------|------|------|--------|-------|
| H1 (Page Title) | Inter / SF Pro | 28px | Bold (700) | `#0F172A` |
| H2 (Section Title) | Inter | 22px | SemiBold (600) | `#0F172A` |
| H3 (Card Title) | Inter | 18px | SemiBold (600) | `#0F172A` |
| Body | Inter | 16px | Regular (400) | `#0F172A` |
| Body Small | Inter | 14px | Regular (400) | `#64748B` |
| Caption | Inter | 12px | Medium (500) | `#94A3B8` |
| Button | Inter | 16px | SemiBold (600) | `#FFFFFF` |
| Number/Stat | Inter | 32px | Bold (700) | `#84CC16` |

### B.3 Card Style
- Background: `#FFFFFF`
- Border radius: 16px
- Shadow: `0 1px 3px rgba(0,0,0,0.06)`
- Padding: 16-20px
- Border: 1px solid `#E2E8F0` (optional, subtle)

### B.4 Button Style
- **Primary:** bg `#84CC16`, text `#FFFFFF`, radius 12px, height 52px, full-width
- **Secondary:** bg `#F7FEE7`, text `#65A30D`, radius 12px, height 48px
- **Ghost:** bg transparent, text `#84CC16`, radius 12px
- **Disabled:** bg `#E2E8F0`, text `#94A3B8`
- All buttons: subtle press animation (scale 0.97)

### B.5 Icon Style
- Style: Outlined, rounded, 24px default
- Library: Material Icons Rounded or Lucide
- Active: `#84CC16`, Inactive: `#94A3B8`

### B.6 Avatar/Illustration Direction
- Style: Flat vector, soft gradients, rounded shapes
- Character: Cute creature/pet, simple shapes, expressive eyes
- Stages: From small blob → armored guardian (5 stages)
- No realistic 3D, keep it 2D friendly and modern
- Body analysis characters: friendly, non-shaming, motivating

### B.7 Spacing & Radius
- Base spacing unit: 4px (4, 8, 12, 16, 20, 24, 32)
- Page padding: 20px horizontal
- Card gap: 12-16px
- Section gap: 24px
- Border radius: Cards 16px, Buttons 12px, Tags/Chips 8px, Avatar 50%

### B.8 Accessibility Notes
- Minimum touch target: 44×44px
- Text contrast ratio ≥ 4.5:1
- Primary on white = 3.2:1 (use dark variant for text)
- All interactive elements with visible focus state
- Support dynamic font scaling

---

## C. User Flow for Google Stitch

```
[1] Splash Screen
 ↓
[2] Welcome Screen (intro slides)
 ↓
[3] Onboarding: Gender & Age
 ↓
[4] Onboarding: Height & Weight
 ↓
[5] Onboarding: Activity Level
 ↓
[6] Onboarding: Body Type (Somatotype)
 ↓
[7] Body Analysis Result (BMI/BMR/TDEE)
 ↓
[8] Register / Login Screen
 ↓
[9] Goal Selection (Bulking/Cutting/Maintain/Lean)
 ↓
[10] Main Dashboard
 ├── [11] Nutrition / Calorie Tracker
 ├── [12] Workout Recommendation
 ├── [13] 60-Days Challenge / Buddy
 └── [14] Profile
```

**Bottom Navigation (post-login):**
1. 🏠 Home (Dashboard)
2. 🍽️ Nutrition (Calorie Tracker)
3. 🏋️ Training (Workout)
4. 🐾 Buddy (Challenge + Pet)
5. 👤 Profile

---

## D. Master Prompt for Google Stitch

```
Design a complete mobile fitness app called "GiziGo" — a health and calorie 
tracking app with gamification, workout recommendations, and a 60-day 
transformation challenge with a virtual pet companion.

TARGET USERS: General public of all ages (teens to adults), beginners to 
intermediate fitness level, people wanting to lose weight, gain weight, or 
maintain a healthy lifestyle.

VISUAL STYLE:
- Modern minimalist, clean premium mobile UI
- Soft green aesthetic with off-white background
- Light mode only
- Rounded cards (16px radius) with subtle shadows
- Clean white card surfaces on #F8FAFC background
- Primary color: #84CC16 (lime green)
- Pale green highlights: #F7FEE7
- Dark text: #0F172A, Secondary text: #64748B
- Inter or SF Pro font family
- Smooth, friendly, non-intimidating interface
- Material 3 design influence
- No heavy gradients, keep it flat and clean
- Mobile screen size: 390x844 (iPhone 14 / standard Android)

NAVIGATION: Bottom navigation bar with 5 tabs:
1. Home (Dashboard) — daily summary, calories, streak, companion
2. Nutrition — food logging, calorie tracker, macro chart
3. Training — workout plans, exercise library
4. Buddy — virtual pet, 60-day challenge, streak detail, achievements
5. Profile — user data, weight history, settings

SCREENS TO DESIGN (in order):

1. SPLASH SCREEN: Centered GiziGo logo on #F8FAFC background, lime green 
   accent, tagline "Evolusi Sehatmu Dimulai di Sini"

2. WELCOME SCREEN: 2-3 intro slides explaining app benefits, illustration 
   of healthy lifestyle, CTA button "Mulai Sekarang"

3. ONBOARDING (multi-step with progress indicator):
   - Step 1: Gender selection (male/female cards) + age input
   - Step 2: Height (cm) + Weight (kg) sliders or inputs
   - Step 3: Activity level selection (5 levels with icons and descriptions)
   - Step 4: Body type / Somatotype (Ectomorph/Mesomorph/Endomorph with 
     illustrated body silhouettes)

4. BODY ANALYSIS RESULT: Show BMI category with friendly animated character, 
   BMR and TDEE values, recommended daily calories, motivational message, 
   CTA "Simpan & Mulai Program". Character varies by BMI category:
   - Underweight: small cute creature, encouraging message
   - Ideal: confident athletic character, positive reinforcement  
   - Overweight: cute chubby character (NO body shaming), supportive message

5. LOGIN/REGISTER: Clean auth forms, Google Sign-In button, email + password, 
   toggle between login and register

6. GOAL SELECTION: Choose from Bulking/Cutting/Maintain/Lean Body with 
   visual cards showing target calorie adjustment

7. DASHBOARD: 
   - Greeting header with user name
   - Circular calorie gauge (consumed / target)
   - Macro progress bars (Protein, Carbs, Fat)
   - Streak fire counter with flame icon
   - Mini companion card showing pet with mood
   - 60-day challenge progress bar
   - Quick action buttons (Add Food, Start Workout)
   - Daily mission card

8. NUTRITION SCREEN:
   - Daily calorie summary (consumed vs target vs remaining)
   - Meal sections (Breakfast, Lunch, Dinner, Snack) with add buttons
   - Food items with calories and macro badges
   - Macro distribution donut/bar chart
   - Burned calories section (activity log)
   - Food recommendation cards based on remaining calories

9. WORKOUT SCREEN:
   - Today's recommended workout plan card
   - Exercise cards with: name, duration, calories, muscle target, difficulty
   - Categories: Strength, Cardio, HIIT, Flexibility
   - Workout completion tracking

10. BUDDY SCREEN:
    - Large virtual pet/companion display with mood indicator
    - XP progress bar and current level
    - Evolution stage indicator (5 stages visual)
    - 60-day challenge timeline with daily checkmarks
    - Milestone badges
    - Streak detail with calendar view
    - Companion dialogue bubble with motivational text

11. PROFILE SCREEN:
    - Profile header (name, avatar, current stats)
    - Body data cards (Height, Weight, BMI, Goal)
    - Weight history line chart
    - Settings list (Edit Profile, Notifications, About, Logout)
    - Health disclaimer note

GAMIFICATION ELEMENTS:
- Streak counter with fire emoji and celebration animation
- XP points and level system
- Virtual pet that evolves through 5 stages
- 60-day challenge with daily checklist and milestones
- Achievement badges

IMPORTANT NOTES:
- All text and messages must be positive and motivating
- No body shaming imagery or language
- Design must be easily implementable in Flutter
- Use consistent spacing (multiples of 4px)
- All cards should be reusable component patterns
- Keep UI clean, not crowded — use whitespace generously
- Health disclaimer visible in relevant screens
```

---

## E. Per-Screen Prompts

### E.1 Splash Screen
```
Design a mobile splash screen for "GiziGo" fitness app.

Layout:
- Centered vertically and horizontally
- GiziGo logo (text-based, bold, lime green #84CC16)
- Tagline below: "Evolusi Sehatmu Dimulai di Sini" in #64748B
- Background: #F8FAFC
- Subtle pulse or fade-in animation feel
- No buttons, no navigation

Size: 390x844px mobile screen
Style: Clean, minimal, modern, premium
```

### E.2 Welcome Screen
```
Design a mobile welcome/onboarding intro screen for "GiziGo" health app.

Layout:
- Top 60%: Illustration area showing friendly health/fitness scene
  (person exercising happily, healthy food, nature elements)
- Bottom 40%: 
  - Title: "Mulai Perjalanan Sehatmu" (bold, 24px, #0F172A)
  - Subtitle: "Track kalori, dapatkan rekomendasi workout personal, 
    dan capai target tubuh idealmu dalam 60 hari" (#64748B, 14px)
  - Page dots indicator (3 slides)
  - Primary button: "Mulai Sekarang" (full-width, #84CC16, white text, 
    rounded 12px)
  - Text link: "Sudah punya akun? Login" (#84CC16)

Background: #F8FAFC
Style: Friendly, inviting, modern, not intimidating
Illustration style: Flat vector, soft colors, rounded shapes
```

### E.3 Onboarding Input Screen
```
Design a multi-step mobile onboarding form for "GiziGo" fitness app.

Screen shows Step 2 of 5 (Body Data):
- Top: Progress bar (40% filled, #84CC16 on #E2E8F0)
- Step label: "Data Tubuh" in bold
- Back arrow top-left

Form fields:
- "Tinggi Badan" label with slider (140-220 cm) showing current value 
  in large green number
- "Berat Badan" label with slider (30-200 kg) showing current value 
  in large green number
- Both inputs have +/- buttons on sides for precise adjustment

Bottom:
- "Lanjut" primary button (full-width, #84CC16)
- Safe area padding

Background: #F8FAFC
Cards: White #FFFFFF with 16px radius for each input section
Style: Clean, spacious, easy to read, large touch targets
```

### E.4 Body Analysis Result Screen
```
Design a mobile body analysis result screen for "GiziGo" fitness app.

This screen shows after user completes onboarding data input.

Layout:
- Top section: Friendly character/illustration based on BMI result
  (show "Ideal" variant: confident, athletic, glowing character)
- Title: "Analisis Tubuhmu" (bold, centered)
- BMI badge: "Normal — 22.4" in green pill badge

Result cards (white cards, 16px radius):
- Card 1: "BMR" — "1,650 kkal/hari" with info icon
  Subtitle: "Kalori dasar yang dibutuhkan tubuhmu"
- Card 2: "TDEE" — "2,310 kkal/hari" with info icon
  Subtitle: "Total kalori berdasarkan aktivitas harianmu"  
- Card 3: "Rekomendasi" — brief personalized tip

Motivational message: "Fondasi tubuhmu sudah bagus. Saatnya 
berkembang lebih jauh!" in italic, #64748B

Bottom CTA: "Simpan & Mulai Program →" (primary button, full-width)

Background: #F8FAFC
Character style: Flat, cute, friendly, motivating
No body shaming — all positive language
```

### E.5 Dashboard
```
Design a mobile dashboard home screen for "GiziGo" fitness app.

Top section:
- Greeting: "Halo, Aldi! 👋" (bold, left-aligned)
- Subtitle: "Hari ke-12 dari 60-Days Challenge"
- Streak badge: "🔥 12" in orange pill

Main calorie card (large, white, 16px radius):
- Circular progress gauge showing 1,450/2,310 kkal
- "Sisa: 860 kkal" below gauge
- Three mini bars: Protein 65g/145g, Carbs 120g/290g, Fat 35g/64g

Cards below (scrollable):
- Companion mini card: Small pet illustration + "Buddy senang! 
  Kamu konsisten hari ini" + XP bar (Level 8)
- Challenge progress: "60-Days Challenge" progress bar 20%
- Quick actions row: "🍽️ Catat Makan" + "🏋️ Mulai Workout" 
  (two buttons side by side)
- Daily mission card: checklist with 2/4 completed

Bottom: 5-tab navigation bar (Home active with green icon)

Background: #F8FAFC
Style: Clean, spacious, card-based, informative but not crowded
```

### E.6 Nutrition Tracker
```
Design a mobile nutrition/calorie tracker screen for "GiziGo" app.

Top summary card:
- Three columns: "Dikonsumsi: 1,450" | "Target: 2,310" | "Sisa: 860"
- Small macro bars below (P/C/F with percentages)

Meal sections (expandable white cards):
- "🌅 Sarapan — 450 kkal" with "+" add button
  - Food items: "Nasi Putih 150g — 195 kkal" with P/C/F mini badges
  - "Telur Rebus 2 butir — 156 kkal"
- "☀️ Makan Siang — 620 kkal" with "+" add button
- "🌙 Makan Malam — 380 kkal" with "+" add button  
- "🍪 Snack — 0 kkal" with "+" add button

Burned calories section:
- "🔥 Kalori Terbakar: 320 kkal" 
- Activity: "Jogging 30 menit — 320 kkal"

Bottom section: "Rekomendasi Makanan" horizontal scroll cards
- Food cards: image + name + calories that fit remaining quota

Bottom nav: Nutrition tab active (green)
Background: #F8FAFC
```

### E.7 Workout Recommendation
```
Design a mobile workout recommendation screen for "GiziGo" app.

Top card:
- "Workout Hari Ini" title
- Personalized label: "Untuk Ectomorph • Bulking • Pemula"
- Estimated duration: "~45 menit" | Calories: "~280 kkal"

Workout list (white cards, 16px radius):
- Exercise card 1: "Bench Press" | "3 set × 10 rep" | 
  Target: Chest | "🟢 Beginner"
- Exercise card 2: "Squat" | "3 set × 12 rep" | 
  Target: Legs | "🟢 Beginner"
- Exercise card 3: "Deadlift" | "3 set × 8 rep" | 
  Target: Back | "🟡 Intermediate"
- Each card has a checkbox for completion

Category filter chips at top: All | Strength | Cardio | HIIT | Flexibility

Bottom button: "Selesai Workout ✓" (primary, full-width)
- Shows XP reward: "+30 XP"

Bottom nav: Training tab active
Background: #F8FAFC
Style: Clean, actionable, easy to follow
```

### E.8 60-Days Challenge / Buddy
```
Design a mobile gamification screen for "GiziGo" app showing the 
virtual pet companion and 60-day challenge.

Top section — Companion display:
- Large friendly creature illustration (Stage 2: Young Warrior)
- Name: "Buddy" with level badge "Lv. 8"
- Mood indicator: "😊 Senang"
- XP progress bar: 450/600 XP to next level
- Speech bubble: "Streak kamu keren! Aku hampir berevolusi!"

Evolution timeline (horizontal):
- 5 stage icons: [✓ Tiny] → [● Young Warrior] → [○ Fighter] → 
  [○ Knight] → [○ Guardian]

Challenge section:
- "60-Days Challenge" header with "Hari 12/60"
- Calendar grid showing completed days (green), today (outlined), 
  future (gray)
- Today's checklist:
  - [✓] Catat semua meal
  - [✓] Penuhi target kalori  
  - [ ] Selesaikan workout
  - [ ] Minum air 2L

Streak card:
- "🔥 Streak: 12 Hari" large number
- "Rekor terbaikmu: 12 hari"
- Freeze remaining: "❄️ 1 freeze tersisa minggu ini"

Bottom nav: Buddy tab active
Background: #F8FAFC
```

### E.9 Profile
```
Design a mobile profile screen for "GiziGo" health app.

Top section — Profile header:
- User avatar (circle, 80px)
- Name: "Aldi Rahman" (bold)
- Email: "aldi@email.com" (#64748B)
- Goal badge: "🎯 Bulking" in green pill

Body stats cards (2x2 grid, white cards):
- "Tinggi: 175 cm"
- "Berat: 62 kg"
- "BMI: 20.2 (Normal)"
- "Umur: 21 thn"

Calculated values card:
- "BMR: 1,650 kkal" | "TDEE: 2,310 kkal" | "Target: 2,610 kkal"

Weight history chart:
- Simple line chart showing weight over last 30 days
- Current: 62 kg, Start: 58 kg

Settings list:
- "✏️ Edit Profil"
- "🎯 Ubah Goal"
- "🔔 Notifikasi"
- "📋 Health Disclaimer"
- "ℹ️ Tentang GiziGo"
- "🚪 Logout" (red text)

Bottom nav: Profile tab active
Background: #F8FAFC
```

---

## F. Iteration Prompts for Google Stitch

Use these prompts to refine the generated designs:

### F.1 Premium Polish
```
Make the design more premium and polished. Add subtle shadows to cards, 
increase whitespace between sections, make typography hierarchy clearer. 
Keep the soft green #84CC16 aesthetic. Ensure it feels like a top-tier 
health app, not a student project.
```

### F.2 Cleaner Spacing
```
Improve spacing consistency. Use 8px base grid. Add more breathing room 
between cards (16px gap). Reduce visual clutter. Make sure no section 
feels cramped. Page horizontal padding should be 20px.
```

### F.3 Flutter-Ready
```
Adjust the design to be more suitable for Flutter implementation. 
Use standard Material 3 components where possible. Avoid complex 
overlapping layers. Use simple card-based layouts. Ensure all 
elements can be built with standard Flutter widgets (Container, 
Card, Column, Row, Stack). Avoid custom paint-heavy designs.
```

### F.4 Less Crowded
```
The UI feels too crowded. Remove or collapse non-essential elements. 
Use progressive disclosure — show summary first, detail on tap. 
Reduce the number of visible cards to 4-5 per screen max. 
Add more whitespace. Make the interface breathe.
```

### F.5 Dashboard Readability
```
Improve the health dashboard readability. Make the calorie gauge larger 
and more prominent. Use color coding consistently (green = on track, 
yellow = warning, red = over). Make macro progress bars thicker and 
add percentage labels. Ensure numbers are large enough to read at 
a glance.
```

### F.6 Cuter Pet
```
Make the virtual pet/companion character more cute and appealing while 
keeping it modern. Use rounded shapes, large expressive eyes, soft 
pastel accent colors. The character should feel like a Tamagotchi 
meets modern flat design. Keep it simple enough for Flutter 
implementation (vector-style, not complex 3D).
```

### F.7 Simpler Onboarding
```
Simplify the onboarding flow. Use one input per screen with large 
interactive elements (big selection cards, sliders with large handles). 
Add progress dots, not a bar. Make each step feel quick and effortless. 
Use illustrations to make it engaging. Maximum 5 screens before 
showing the analysis result.
```

### F.8 Better Body Analysis
```
Improve the body analysis result screen. Make the character illustration 
larger and more emotionally engaging. Show BMR and TDEE in a visual way 
(not just numbers). Add a simple infographic explaining what the numbers 
mean. Make the motivational message more prominent. The CTA should feel 
like an exciting next step, not a form submission.
```

### F.9 Improve Nutrition Tracker
```
Make the nutrition tracker screen more intuitive. Use a timeline layout 
for meals (morning to night). Make the "add food" action more prominent 
with a floating action button. Show remaining calories as a large 
encouraging number. Add quick-add buttons for common foods. Make 
macro bars more visual with icons for protein, carbs, fat.
```

### F.10 Challenge Screen Gamification
```
Make the 60-day challenge screen feel more like a game. Add a journey 
map visual (path with milestones). Show daily checkmarks as a streak 
calendar with fire effects on completed days. Add celebration confetti 
animation indicators. Make milestone badges look like achievement 
trophies. The companion should be visually reacting to challenge 
progress.
```

---

## G. Flutter Implementation Notes

### G.1 Component Mapping

| Stitch Element | Flutter Widget |
|----------------|----------------|
| Card | `Container` with `BoxDecoration` (radius 16, shadow) |
| Primary Button | `ElevatedButton` with custom `ButtonStyle` |
| Secondary Button | `OutlinedButton` or `TextButton` |
| Progress Bar | `LinearProgressIndicator` or custom `CustomPaint` |
| Circular Gauge | `CircularProgressIndicator` or `fl_chart` |
| Bottom Nav | `BottomNavigationBar` with 5 items |
| Slider | `Slider` with custom theme |
| Chip/Tag | `Chip` or `Container` with pill shape |
| List Item | `ListTile` or custom `Row` in `Container` |
| Chart | `fl_chart` package |
| Tab Filter | `ChoiceChip` or `ToggleButtons` |

### G.2 Layout Guidelines
- Use `SingleChildScrollView` > `Column` for scrollable pages
- Use `Padding(padding: EdgeInsets.symmetric(horizontal: 20))` for page margin
- Card gaps: `SizedBox(height: 12)` or `SizedBox(height: 16)`
- Section gaps: `SizedBox(height: 24)`
- Wrap bottom nav pages in `IndexedStack` or `PageView`

### G.3 Responsive Targets
- Minimum: 360×800 (small Android)
- Design target: 390×844 (iPhone 14 / standard Android)
- Maximum comfortable: 430×932 (iPhone 15 Pro Max / large Android)
- Use `MediaQuery` and `LayoutBuilder` for adaptive sizing
- Avoid fixed pixel heights for containers — use `Flexible`/`Expanded`

### G.4 Reusable Widget Patterns
Build these as shared widgets from Stitch designs:
1. `AppCard` — White card with radius 16, shadow, padding
2. `AppButton` — Primary/Secondary/Ghost variants
3. `AppProgressBar` — Horizontal progress with label
4. `CalorieGauge` — Circular calorie display
5. `MacroBar` — Single macro nutrient bar (P/C/F)
6. `MealSection` — Expandable meal group with food items
7. `FoodItemTile` — Single food entry with calories and macros
8. `StreakBadge` — Fire icon with streak count
9. `CompanionCard` — Mini pet display with mood and XP
10. `MissionCheckItem` — Checkable daily mission item

### G.5 Animation Notes
- Keep animations subtle: 200-300ms duration
- Use `AnimatedContainer` for state changes
- Use `flutter_animate` for entrance animations
- Avoid heavy `CustomPainter` animations
- Celebration effects: use `confetti` or simple scale/bounce

### G.6 Do's and Don'ts

**Do:**
- Use Material 3 design tokens
- Keep card-based layouts consistent
- Use bottom sheet for forms/detail instead of new pages where possible
- Maintain 20px horizontal page padding
- Use consistent icon style (rounded, outlined)

**Don't:**
- Use heavy/complex gradient overlays
- Create deeply nested widget trees from Stitch designs
- Use pixel-perfect positioning from Stitch — adapt to Flutter flex layout
- Ignore safe area insets (notch, bottom bar)
- Make custom paint-heavy animations for MVP

### G.7 Asset Export from Stitch
When exporting designs from Google Stitch for Flutter:
- Export illustrations as SVG (use `flutter_svg`) or PNG @2x/@3x
- Export icons as SVG or use Material Icons equivalent
- Note exact hex colors and map to `AppColors` constants
- Note exact spacing values and map to `AppSpacing` constants
- Note font sizes and weights for `AppTypography`
- Screenshot each screen for reference in `docs/screenshots/`
