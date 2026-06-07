# DEEN DAILY BY SOFTMAT — COMPLETE MASTER BUILD PROMPT
### For AI Code Generation (Cursor / Claude / Gemini / GPT-4o)

---

> **INSTRUCTION TO AI**: Read this entire prompt before writing a single line of code. This is a production-grade Islamic lifestyle super-app. Every screen, every component, every controller must be built with enterprise-level quality. No placeholders. No TODO comments. No simplified stubs. Build it complete.

---

## ═══════════════════════════════════════
## PART 1 — PROJECT IDENTITY & VISION
## ═══════════════════════════════════════

**App Name**: Deen Daily  
**Company**: SoftMat  
**Category**: Islamic Lifestyle Super-App  
**Platforms**: Android, iOS, Flutter Web (Admin Panel)  
**Architecture**: Flutter + GetX + Firebase + Gemini AI  
**Design Philosophy**: World-class premium UI, inspired by Muslim Pro, Pillars, Headspace, Duolingo, Revolut, and Notion — but more refined, more animated, more complete.

**Core Mission**: Replace 10+ separate Islamic apps with one unified, beautiful, offline-first ecosystem.

---

## ═══════════════════════════════════════
## PART 2 — COMPLETE TECH STACK
## ═══════════════════════════════════════

### Flutter Packages (pubspec.yaml — complete list)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  get: ^4.6.6

  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.6.0
  firebase_messaging: ^14.7.10
  firebase_analytics: ^10.8.0
  firebase_crashlytics: ^3.4.9
  firebase_remote_config: ^4.3.9
  firebase_app_check: ^0.2.1+8
  firebase_performance: ^0.9.3+8

  # Local Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.2

  # UI & Design
  flutter_svg: ^2.0.9
  lottie: ^2.7.0
  rive: ^0.12.4
  flutter_screenutil: ^5.9.0
  shimmer: ^3.0.0
  cached_network_image: ^3.3.1
  flutter_animate: ^4.3.0
  glass_kit: ^3.0.0
  blur: ^3.1.0
  animated_text_kit: ^4.2.2
  dotted_border: ^2.1.0
  fl_chart: ^0.65.0
  percent_indicator: ^4.2.3
  smooth_page_indicator: ^1.1.0
  carousel_slider: ^4.2.1
  expandable: ^5.0.1
  timeline_tile: ^2.0.0

  # Quran & Islamic
  quran: ^2.1.2

  # Location & Maps
  geolocator: ^10.1.0
  geocoding: ^2.1.1
  flutter_map: ^6.1.0
  latlong2: ^0.9.0
  adhan: ^1.1.0   # Prayer times calculation

  # Qibla
  flutter_qiblah: ^2.1.0
  flutter_compass: ^0.7.0

  # Audio
  just_audio: ^0.9.36
  audio_session: ^0.1.18
  just_audio_background: ^0.0.1-beta.11

  # Permissions
  permission_handler: ^11.1.0

  # Connectivity
  connectivity_plus: ^5.0.2
  internet_connection_checker: ^1.0.0+1

  # AI
  google_generative_ai: ^0.4.0
  flutter_tts: ^3.8.5
  speech_to_text: ^6.6.0

  # Notifications
  flutter_local_notifications: ^16.3.0

  # Internationalization
  intl: ^0.18.1
  flutter_localizations:
    sdk: flutter
  easy_localization: ^3.0.3

  # Zakat Calculator
  # (custom logic — no package needed)

  # Haptics
  vibration: ^1.8.4
  flutter_haptic_feedback: ^0.1.0

  # Image
  image_picker: ^1.0.7
  image_cropper: ^5.0.1

  # QR
  qr_flutter: ^4.1.0

  # Charts
  syncfusion_flutter_charts: ^23.2.7

  # Utilities
  uuid: ^4.2.2
  dartz: ^0.10.1
  equatable: ^2.0.5
  url_launcher: ^6.2.4
  share_plus: ^7.2.1
  path_provider: ^2.1.2
  dio: ^5.4.0
  retrofit: ^4.1.0
  json_annotation: ^4.8.1
  freezed_annotation: ^2.4.1
  rxdart: ^0.27.7
  collection: ^1.18.0
  intl_phone_field: ^3.2.0
  pinput: ^3.0.1
  flutter_rating_bar: ^4.0.1
  timeago: ^3.6.1
  in_app_purchase: ^3.1.13
  flutter_native_splash: ^2.3.10
  app_links: ^4.0.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.7
  hive_generator: ^2.0.1
  json_serializable: ^6.7.1
  freezed: ^2.4.5
  retrofit_generator: ^8.1.0
  flutter_launcher_icons: ^0.13.1
  mockito: ^5.4.4
  bloc_test: ^9.1.5
```

---

## ═══════════════════════════════════════
## PART 3 — STRICT GETX ARCHITECTURE
## ═══════════════════════════════════════

### Architecture Flow
```
UI Screen → GetxController → Repository → DataSource → Firebase/Hive/API
```

### RULES (Never Break These):
- ✅ Use `GetMaterialApp` — never `MaterialApp`
- ✅ Use `GetxController` for every feature controller
- ✅ Use `Bindings` for every route — lazy-load dependencies
- ✅ Use `Obx(() => ...)` for reactive UI
- ✅ Use `RxBool`, `RxString`, `RxInt`, `RxDouble`, `RxList`, `RxMap` for all state
- ✅ Use `.obs` suffix on every state variable
- ✅ Use `Get.find<Controller>()` for dependency injection
- ✅ Use `Get.toNamed('/route')` for navigation
- ❌ Never use Provider, Riverpod, or Bloc
- ❌ Never use `setState` anywhere
- ❌ Never call Firebase directly from UI layer

### Example Controller Pattern:
```dart
class PrayerController extends GetxController {
  final PrayerRepository _repository;
  PrayerController(this._repository);

  final RxList<PrayerTime> prayerTimes = <PrayerTime>[].obs;
  final RxString nextPrayer = ''.obs;
  final RxInt countdown = 0.obs;
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPrayerTimes();
    startCountdown();
  }

  Future<void> fetchPrayerTimes() async {
    isLoading.value = true;
    final result = await _repository.getPrayerTimes();
    result.fold(
      (failure) {
        hasError.value = true;
        errorMessage.value = failure.message;
      },
      (times) => prayerTimes.assignAll(times),
    );
    isLoading.value = false;
  }

  void startCountdown() {
    // Timer logic here
  }
}
```

---

## ═══════════════════════════════════════
## PART 4 — COMPLETE FOLDER STRUCTURE
## ═══════════════════════════════════════

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── api_constants.dart
│   │   ├── asset_constants.dart
│   │   ├── color_constants.dart
│   │   └── string_constants.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── network/
│   │   ├── network_info.dart
│   │   └── dio_client.dart
│   ├── utils/
│   │   ├── date_utils.dart
│   │   ├── hijri_utils.dart
│   │   ├── prayer_utils.dart
│   │   ├── zakat_calculator.dart
│   │   ├── validators.dart
│   │   └── extensions.dart
│   └── mixins/
│       └── loading_mixin.dart
│
├── data/
│   ├── datasources/
│   │   ├── remote/
│   │   │   ├── auth_remote_datasource.dart
│   │   │   ├── prayer_remote_datasource.dart
│   │   │   ├── quran_remote_datasource.dart
│   │   │   └── ...
│   │   └── local/
│   │       ├── auth_local_datasource.dart
│   │       ├── quran_local_datasource.dart
│   │       └── hive_manager.dart
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── prayer_model.dart
│   │   ├── quran_model.dart
│   │   ├── hadith_model.dart
│   │   ├── dua_model.dart
│   │   ├── goal_model.dart
│   │   ├── achievement_model.dart
│   │   └── ...
│   └── repositories/
│       ├── auth_repository_impl.dart
│       ├── prayer_repository_impl.dart
│       └── ...
│
├── domain/
│   ├── entities/
│   │   ├── user_entity.dart
│   │   ├── prayer_entity.dart
│   │   └── ...
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── prayer_repository.dart
│   │   └── ...
│   └── usecases/
│       ├── auth/
│       ├── prayer/
│       ├── quran/
│       └── ...
│
├── modules/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   │   ├── bindings/auth_binding.dart
│   │   ├── controllers/auth_controller.dart
│   │   ├── views/
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   └── widgets/
│   ├── home/
│   ├── prayer/
│   ├── qibla/
│   ├── quran/
│   ├── hifz/
│   ├── hadith/
│   ├── duas/
│   ├── tasbeeh/
│   ├── learning/
│   ├── ai_assistant/
│   ├── ramadan/
│   ├── hajj_umrah/
│   ├── zakat/
│   ├── family/
│   ├── community/
│   ├── mosque_finder/
│   ├── kids/
│   ├── calendar/
│   ├── goals/
│   ├── profile/
│   └── settings/
│
├── services/
│   ├── firebase_service.dart
│   ├── notification_service.dart
│   ├── audio_service.dart
│   ├── location_service.dart
│   ├── ai_service.dart
│   ├── prayer_time_service.dart
│   ├── adhan_service.dart
│   ├── analytics_service.dart
│   └── cache_service.dart
│
├── routes/
│   ├── app_routes.dart
│   └── app_pages.dart
│
├── bindings/
│   └── initial_binding.dart
│
├── themes/
│   ├── app_theme.dart
│   ├── light_theme.dart
│   ├── dark_theme.dart
│   ├── ramadan_theme.dart
│   └── eid_theme.dart
│
├── widgets/
│   ├── common/
│   │   ├── premium_button.dart
│   │   ├── premium_card.dart
│   │   ├── glass_card.dart
│   │   ├── gradient_text.dart
│   │   ├── shimmer_loader.dart
│   │   ├── custom_bottom_nav.dart
│   │   ├── arabic_text.dart
│   │   ├── lottie_widget.dart
│   │   └── error_widget.dart
│   └── feature/
│       ├── prayer_countdown_widget.dart
│       ├── quran_verse_card.dart
│       ├── hadith_card.dart
│       └── ...
│
├── localization/
│   ├── en.json
│   ├── ar.json
│   ├── ur.json
│   ├── tr.json
│   ├── id.json
│   └── fr.json
│
└── main.dart
```

---

## ═══════════════════════════════════════
## PART 5 — DESIGN SYSTEM (BUILD EXACTLY)
## ═══════════════════════════════════════

### Color Palette

```dart
// lib/core/constants/color_constants.dart
class AppColors {
  // Primary Brand
  static const Color primary = Color(0xFF0E9F6E);
  static const Color primaryDark = Color(0xFF047857);
  static const Color primaryLight = Color(0xFF34D399);
  static const Color primarySurface = Color(0xFFECFDF5);

  // Secondary
  static const Color secondary = Color(0xFF0F172A);
  static const Color secondaryLight = Color(0xFF1E293B);

  // Gold Accent (for premium elements, Quran, achievements)
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF5E070);
  static const Color goldDark = Color(0xFFB8860B);

  // Backgrounds
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color darkBg = Color(0xFF0B1120);
  static const Color darkCard = Color(0xFF131E2E);
  static const Color darkSurface = Color(0xFF1A2740);

  // Prayer Colors (each prayer has unique color)
  static const Color fajrColor = Color(0xFF6366F1);   // Indigo
  static const Color dhuhrColor = Color(0xFF0E9F6E);  // Green
  static const Color asrColor = Color(0xFFF59E0B);    // Amber
  static const Color maghribColor = Color(0xFFEC4899); // Pink
  static const Color ishaColor = Color(0xFF8B5CF6);   // Purple

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0E9F6E), Color(0xFF047857)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFF5E070), Color(0xFFB8860B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0B1120), Color(0xFF131E2E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient fajrGradient = LinearGradient(
    colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4338CA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient dhuhrGradient = LinearGradient(
    colors: [Color(0xFF064E3B), Color(0xFF065F46), Color(0xFF047857)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient asrGradient = LinearGradient(
    colors: [Color(0xFF78350F), Color(0xFF92400E), Color(0xFFB45309)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient maghribGradient = LinearGradient(
    colors: [Color(0xFF831843), Color(0xFF9D174D), Color(0xFFBE185D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient ishaGradient = LinearGradient(
    colors: [Color(0xFF2E1065), Color(0xFF3B0764), Color(0xFF4C1D95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Ramadan Special
  static const LinearGradient ramadanGradient = LinearGradient(
    colors: [Color(0xFF1A0A00), Color(0xFF3D1505), Color(0xFF6B2D0F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
```

### Typography System

```dart
// lib/themes/app_typography.dart
// Import in pubspec: google_fonts: ^6.1.0

class AppTypography {
  // English - Use Poppins (headings) + Inter (body)
  static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );

  static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
  );

  static TextStyle body1 = GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static TextStyle body2 = GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static TextStyle caption = GoogleFonts.inter(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  static TextStyle button = GoogleFonts.poppins(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
  );

  // Arabic - Use Noto Naskh Arabic
  static TextStyle arabicLarge = const TextStyle(
    fontFamily: 'NotoNaskhArabic',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 2.0,
  );

  static TextStyle arabicMedium = const TextStyle(
    fontFamily: 'NotoNaskhArabic',
    fontSize: 22,
    fontWeight: FontWeight.w500,
    height: 1.8,
  );

  static TextStyle arabicSmall = const TextStyle(
    fontFamily: 'NotoNaskhArabic',
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.8,
  );
}
```

### Spacing & Radius System

```dart
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double full = 100.0;
}
```

---

## ═══════════════════════════════════════
## PART 6 — PREMIUM UI COMPONENTS (BUILD ALL)
## ═══════════════════════════════════════

### 6.1 Glass Card Widget
```dart
// Use this EVERYWHERE for premium feel
class GlassCard extends StatelessWidget {
  // Semi-transparent frosted glass with blur
  // Gradient border (1px, white 15% opacity)
  // Background: white 8% opacity (dark) or white 60% (light)
  // Border radius: 20px
  // Box shadow: 0 8px 32px rgba(0,0,0,0.1)
  // BackdropFilter: blur(20px)
}
```

### 6.2 Premium Button
```dart
class PremiumButton extends StatelessWidget {
  // Large CTA button: height 56px, border radius 16px
  // Gradient fill: primary gradient
  // Press animation: scale 0.96 + haptic feedback
  // Loading state: shows Lottie spinner
  // Disabled state: opacity 0.4
  // Icon support: leading icon with 8px gap
  // Shadow: 0 4px 24px primary.withOpacity(0.4)
}
```

### 6.3 Shimmer Loader
```dart
// Use for ALL loading states, never CircularProgressIndicator
// Match the exact shape of content being loaded
// Animate from left to right with 1.2s duration
// Colors: grey[300] to grey[100] (light) / grey[800] to grey[700] (dark)
```

### 6.4 Custom Bottom Navigation Bar
```dart
class CustomBottomNavBar extends StatelessWidget {
  // Tabs: Home, Quran, Worship, Learn, Community
  // Height: 72px + safe area
  // Background: glass effect with blur
  // Selected: SVG icon fills with primary color + animated label
  // Unselected: SVG icon in grey[500]
  // Active indicator: small green dot below icon
  // Tab switch animation: scale bounce 1.0 -> 1.2 -> 1.0 (150ms)
  // Use Rive animation for active state if .riv file available
  // Haptic feedback on every tab switch
  // No border — use shadow instead
}
```

### 6.5 Arabic Text Widget
```dart
class ArabicText extends StatelessWidget {
  // Always RTL direction
  // Font: NotoNaskhArabic
  // Support: diacritics (Tashkeel)
  // Auto-resize based on container
  // Golden glow on Quran verses: TextShadow gold 0.3 opacity
}
```

### 6.6 Prayer Countdown Widget
```dart
class PrayerCountdownWidget extends StatelessWidget {
  // Animated circular countdown arc (not just text)
  // Arc color changes with each prayer (fajrColor, dhuhrColor, etc.)
  // Center: next prayer name in Poppins 600 + time remaining HH:MM:SS
  // Outer ring: gradient stroke, animates counterclockwise
  // Below: row of 5 prayer indicators with filled/unfilled dots
  // When prayer time hits: Lottie celebration burst animation
  // Background adapts to time of day (dawn/day/sunset/night gradient)
}
```

### 6.7 Streak Counter Widget
```dart
class StreakCounterWidget extends StatelessWidget {
  // Fire emoji + number with animated flip counter
  // When streak increases: fire Lottie animation plays
  // Background: gradient chip, primary to orange
  // Week view: 7 circle indicators, filled = completed
  // Milestone banners at 7, 30, 100 days
}
```

---

## ═══════════════════════════════════════
## PART 7 — SCREEN-BY-SCREEN UI SPECIFICATION
## ═══════════════════════════════════════

### 7.1 SPLASH SCREEN
```
Background: full screen dark gradient (0xFF0B1120 → 0xFF131E2E)
Center: Deen Daily logo (SVG) + Lottie animation (moon + stars rising)
Below logo: "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ" in Noto Naskh Arabic, gold color
Bottom: "by SoftMat" caption in Inter, grey
Duration: 3 seconds, then auto-navigate
Animation sequence:
  - Logo fades in with scale 0.8→1.0 (800ms)
  - Lottie plays
  - Arabic text slides up (600ms delay)
  - Logo glows with green shimmer pulse
```

### 7.2 ONBOARDING SCREENS (5 slides)
```
Style: Full-screen immersive, each slide unique gradient background
Navigation: Smooth horizontal page view, dot indicators, skip button

Slide 1 — Welcome:
  Background: Dark navy gradient
  Illustration: Lottie mosque silhouette with stars (from LottieFiles)
  Title: "Your Complete Islamic Companion" (Poppins 700, white)
  Subtitle: "Prayer, Quran, Dhikr, and more — all in one place"
  CTA: "Begin Your Journey →"

Slide 2 — Prayer:
  Background: Fajr gradient (deep indigo)
  Illustration: Animated prayer compass / musallah
  Title: "Never Miss a Prayer"
  Subtitle: "Automatic times, Adhan alerts, Qibla direction"

Slide 3 — Quran:
  Background: Deep green gradient
  Illustration: Open Quran with golden light rays (Lottie)
  Title: "Complete Quran Experience"
  Subtitle: "Read, listen, memorize with Hifz tracker"

Slide 4 — Learn:
  Background: Gold-tinted dark
  Illustration: Animated books / lamp
  Title: "Grow in Knowledge"
  Subtitle: "Hadith, Duas, Islamic AI assistant"

Slide 5 — Personalize:
  Background: Primary gradient
  Form: Select madhab (Hanafi/Shafi/Maliki/Hanbali)
  Form: Select calculation method
  Form: Location permission request
  CTA: "Get Started" (large premium button)
```

### 7.3 AUTH SCREENS

#### Login Screen:
```
Background: Dark background with subtle geometric Islamic pattern (SVG overlay, 5% opacity)
Top: App logo small + "Welcome Back" heading
Social Buttons:
  - Google (white card, Google logo SVG, "Continue with Google")
  - Apple (black card, Apple SVG, "Continue with Apple") — iOS only
Divider: "— or continue with email —"
Fields:
  - Email: rounded border 12px, prefix icon (envelope SVG), focus glow primary
  - Password: same + suffix eye toggle icon
Forgot Password: right-aligned link, primary color
CTA: PremiumButton "Sign In"
Footer: "Don't have an account? Create one →"
Guest Option: "Continue as Guest" text button, subtle
```

#### Register Screen:
```
Same background
Fields: Full Name, Email, Password, Confirm Password
Gender toggle: pill-style Male/Female selector
Progress indicator at top: step 1 of 2
CTA: "Create Account"
```

### 7.4 HOME DASHBOARD

```
Layout: Scrollable column, no AppBar (custom header)
Background: Light (#F8FAFC) or Dark (#0B1120) based on theme

═══ HEADER ZONE ═══
Row:
  Left: User avatar (circular, 44px) + "Assalamu Alaikum, [Name]" (Poppins 600)
  Right: Notification bell (SVG, badge if unread) + settings gear SVG

═══ HIJRI DATE BANNER ═══
Full-width card with primary gradient
  Left: Hijri date in large gold Arabic numeral + month name Arabic
  Right: Gregorian date small + day name
  Background: Subtle geometric arabesque pattern (SVG, 10% white)

═══ PRAYER COUNTDOWN CARD ═══
Full-width elevated card (shadow: 0 8px 40px rgba(14,159,110,0.2))
Background: Dynamic gradient based on current time
  - Pre-Fajr: deep midnight blue/purple
  - Post-Fajr: dawn pink/indigo
  - Dhuhr: emerald green
  - Asr: warm amber
  - Maghrib: deep rose/orange
  - Isha: deep purple/navy
Content:
  - "Next Prayer" label (caption, white 70%)
  - Prayer name in Poppins 700 32sp white
  - Arabic name below (Naskh, gold)
  - Animated circular timer (large, centered)
  - HH : MM : SS countdown with animated flip per digit
  - Bottom row: all 5 prayer times with status icons

═══ DAILY AYAH CARD ═══
GlassCard style
  Top: "Ayah of the Day" + bookmark icon
  Center: Arabic verse (large Naskh, gold, centered RTL)
  Below: Translation in English (Inter, italic, grey)
  Bottom: Surah name + verse number badge
  Action: Share icon (generates beautiful shareable image)
  Swipe left: Next verse | Long press: Listen to recitation

═══ QUICK ACTIONS ROW ═══
Horizontal scroll, 6 quick action pills:
  [Qibla] [Tasbeeh] [Duas] [Hadith] [Quran] [Zakat]
Style: GlassCard small, SVG icon + label
  Each has unique accent color matching the feature

═══ TODAY'S PROGRESS CARD ═══
  Prayer completion: 3/5 circles filled (animated)
  Quran pages: progress bar with count
  Dhikr: tasbeeh count
  Goals: X/Y completed
  All animated with flutter_animate staggered entrance

═══ DAILY HADITH CARD ═══
  Similar to Ayah card
  Arabic text + translation + source (Bukhari 123)
  Bookmark, share actions

═══ STREAKS & ACHIEVEMENTS ═══
  Fire icon + "12 Day Streak" animated
  Recent badge unlocked (slide-in animation)

═══ WEATHER + SALAH INFO FOOTER ═══
  Current weather (temp + icon)
  Sunrise/Sunset times
  Moon phase icon
```

### 7.5 PRAYER CENTER SCREEN

```
Header: "Prayer Center" + date + location (city name)

═══ MAIN PRAYER TIMES CARD ═══
Each of 5 prayers gets its own row:
  [Prayer icon SVG] [Name EN] [Name AR] [Time] [Status] [Alarm toggle]
  Active prayer: highlighted row with primary color left border + glow
  Completed: green checkmark fills
  Upcoming: clock icon

Prayer Row Design:
  Height: 64px, padding 16px horizontal
  Separator: subtle dotted line (Islamic geometric)
  Alarm toggle: custom switch with SVG moon/bell icon

═══ QAZA TRACKER TAB ═══
  Count of missed prayers by type
  "Make up" button per prayer type
  Total qaza prayers counter
  Weekly qaza resolution chart (fl_chart bar chart)

═══ ANALYTICS TAB ═══
  Monthly completion heatmap (like GitHub contribution graph)
  Best prayer streak per salah type
  Average completion time
  Improvement graph (fl_chart line chart)

═══ SETTINGS SECTION ═══
  Calculation method dropdown
  Madhab selector (affects Asr time)
  Adhan sound selector (8 options with preview)
  Iqama delay per prayer
  High latitude method
```

### 7.6 QIBLA SCREEN

```
Background: Dark theme forced (looks premium)
Full screen compass

═══ COMPASS VIEW ═══
  Custom painted compass rose (CustomPainter)
  Rotating needle (red = north, green = Qibla)
  Kaaba SVG icon at top of Qibla direction
  Outer ring: beautiful Islamic geometric circle (SVG)
  Degree display: current device heading + Qibla degree

═══ BOTTOM SHEET ═══
  City name + coordinates
  Distance to Makkah (calculated)
  Calibration status
  "Calibrate Compass" button (figure-8 animation guide)

═══ AR MODE BUTTON ═══
  Launches camera with AR Qibla overlay
  Green line superimposed on camera feed pointing to Qibla
```

### 7.7 QURAN SCREEN

```
Tab Bar: Surah List | Juz | Bookmarks | Search | Downloaded

═══ SURAH LIST TAB ═══
Each surah card:
  Left: Surah number in golden hexagon SVG badge
  Center: Name in Poppins (EN) + Arabic name (Naskh)
  Right: Verse count + revelation type badge (Makki/Madani)
  Progress bar below: reading progress %
  Tap to open: beautiful page-flip Hero animation

═══ SURAH READER VIEW ═══
Two modes: Uthmani (traditional page) | Modern (verse list)

Uthmani Mode:
  Cream/off-white background (#FFF8F0)
  Noto Naskh Arabic 22sp, RTL, justified
  Line spacing: 2.0 for readability
  Page turn animation: 3D flip or slide
  Long press on word: popup with translation + transliteration
  Verse number: inside golden medallion circle (in-text SVG)

Modern Mode:
  Each verse in its own card
  Arabic above, translation below
  Action row: [Play] [Bookmark] [Note] [Share] [Tafsir]

Audio Player Bar:
  Sticky bottom bar when playing
  Reciter avatar + name + verse info
  Play/pause, next/prev verse, speed control (0.75x-2x)
  Verse highlight sync: currently playing verse highlighted in gold

═══ SEARCH TAB ═══
  Search Arabic or English
  Results show verse + surah name + tap to navigate

═══ DOWNLOADS MANAGER ═══
  Per-surah download for offline audio
  Storage usage display
  Reciter selection grid (8+ reciters with photo)
```

### 7.8 HIFZ (MEMORIZATION) SCREEN

```
Dashboard:
  Circular progress donut: total Quran memorized %
  Current surah being memorized (card with progress)
  Daily review queue count
  Streak counter

Plans Section:
  New plan wizard: select juz/surah range, daily target verses, revision frequency
  Active plans list with progress bars

Memorization Session Screen:
  Card-flip style: Arabic verse face, translation back
  Swipe right = memorized, swipe left = needs review
  Spaced repetition algorithm (SM-2)
  Audio play for listening mode
  Recording mode: record own recitation, compare
  Session summary: Lottie confetti on completion
```

### 7.9 HADITH SCREEN

```
Collection List:
  6 major books with beautiful cover art cards
  Sahih Bukhari: 7563 hadiths
  Sahih Muslim: 7470 hadiths
  etc.

Each collection:
  Unique color theme and icon
  Download for offline
  Progress tracker (hadiths read)

Hadith Reader:
  Arabic text (Naskh large) + English translation
  Grade/classification badge (Sahih/Hasan/Daif) — color coded
  Chain of narrators (expandable)
  Bookmark + Share + Add to favorites
  Related hadiths suggestions

Daily Hadith Widget:
  Push to Home screen widget (Android)
```

### 7.10 DUAS SCREEN

```
Categories:
  Morning | Evening | Sleep | Wake | Food | Travel | Illness
  Marriage | Exams | Protection | Rain | Parents | Forgiveness
  Each category: SVG illustration + count badge

Category View:
  Scrollable list of duas
  Each dua card:
    Arabic (Naskh, gold, large)
    Transliteration (italic, grey)
    Translation (body1)
    Actions: [Play Audio] [Bookmark] [Share] [Memorize]
    Reference: Quran chapter or Hadith book

Morning/Evening Azkar:
  Sequential mode: swipe through all azkar in order
  Count display: "3/7 recitations done"
  Progress ring around each dua card
  Completion: Lottie celebration
```

### 7.11 TASBEEH (DIGITAL COUNTER) SCREEN

```
Full screen immersive design

Background: Deep dark with subtle particle animation (custom painter)
Center: Large tap button (160px circle)
  Outer ring: animated progress arc (fills as you count)
  Inner: current count in large Poppins 700 (animated flip on increment)
  
Target selector: slide-up sheet with common targets (33, 99, 100, 1000)

Top bar: Selected dhikr name in Arabic + translation
  Subhanallah | Alhamdulillah | Allahu Akbar | La Ilaha IllAllah

Haptic feedback: medium impact on each count

Bottom sheet stats:
  Today's total | Session count | All-time count
  Best session
  Graph: daily tasbeeh counts (7 days)

Multiple counters: swipe between different adhkar
```

### 7.12 AI ISLAMIC ASSISTANT SCREEN

```
Design: Modern chat UI with Islamic aesthetic

Header:
  "Ustadh AI" branding (or "Deen Daily AI")
  Disclaimer badge: "Based on Quran & Sunnah"
  Clear chat + History buttons

Chat Bubbles:
  User: Right-aligned, primary gradient background, white text
  AI: Left-aligned, dark card, white text
  AI includes source references: tappable chips for Quran/Hadith citations
  Sources expand to show full verse/hadith

AI can respond in: English, Arabic, Urdu (based on app language)

Input Bar:
  Text field + Send button
  Mic button: voice input (speech_to_text)
  Speaker button: TTS response
  Suggested questions row (scrollable chips)

Suggested Prompts:
  "What is the ruling on..."
  "Explain the meaning of this verse..."
  "How do I calculate Zakat?"
  "Dua for [situation]"
  "Hadith about [topic]"

Loading state: Three animated dots with Islamic green color
Error: "Currently unavailable" with retry button

Gemini API System Prompt:
  "You are an Islamic AI assistant. Only answer questions related to Islam.
   Always cite Quran or Hadith. Be respectful and scholarly. 
   For fiqh questions, mention madhab differences. 
   Never issue fatwas. Recommend consulting a scholar for complex matters."
```

### 7.13 RAMADAN HUB SCREEN

```
Only fully activates during Ramadan month (detected via Hijri calendar)
Outside Ramadan: preview mode with countdown to Ramadan

Header: Beautiful Ramadan-themed header
  Crescent moon + star Lottie animation
  "Ramadan Mubarak" in gold Arabic calligraphy

Today's Card:
  Day X of Ramadan
  Sehri time: HH:MM (countdown if upcoming)
  Iftar time: HH:MM (countdown if upcoming)
  Countdown flip timer — prominent

Sections:
  🕌 Sehri & Iftar Tracker — log completion
  📖 Ramadan Quran Goal — complete Quran in 30 days
  🌙 Laylatul Qadr Tracker — last 10 nights special UI
  💰 Charity Goal — Sadaqah/Zakat tracker
  📔 Ramadan Journal — daily reflection entry
  🏆 Ramadan Challenges — community challenges

Nightly Special (last 10 nights):
  Special dark starry background
  "Seek Laylatul Qadr tonight" banner
  I'tikaf guide
  Tahajjud prayer guide
```

### 7.14 ZAKAT CALCULATOR SCREEN

```
Clean, form-based layout with financial aesthetic

Step-by-step wizard:
  Step 1: Select Nisab standard (Gold / Silver)
  Step 2: Input assets
    - Cash & Bank Balance
    - Gold (grams → auto-convert to value)
    - Silver (grams → auto-convert)
    - Business inventory value
    - Investments
    - Money owed to you
  Step 3: Deduct liabilities
    - Debts
    - Bills due
  Step 4: Calculate

Results Screen:
  Net Zakatable wealth
  Is Nisab met? (green/red status)
  Zakat amount due (2.5%)
  Breakdown by category
  "Pay Zakat" CTA (links to charity)

Save report to Firestore
```

### 7.15 MOSQUE FINDER SCREEN

```
Full-screen map (flutter_map with OpenStreetMap tiles, dark style)

Bottom Sheet (drag-up):
  Nearby mosques list
  Each card:
    Mosque name (Arabic + transliteration)
    Distance (X km / X m)
    Prayer times if available
    Star rating
    Jummah time badge

Filters:
  Within radius: 1km / 5km / 10km
  Has: Parking | Women's section | Wudu area

Selected mosque:
  Expands card with full detail
  Photo (if available)
  "Get Directions" button
  Share location button
```

### 7.16 FAMILY MODE SCREEN

```
Parent Dashboard:
  Family members list (avatar + name + age)
  Each child's daily progress:
    - Prayers completed
    - Quran read
    - Duas recited
  Shared family goals
  Add member button (invite via link)

Child Dashboard (simplified UI):
  Brighter colors, larger text
  Fun illustrated character mascot
  Daily tasks as fun checklist
  Star rewards system
  "Ask Parent" button for content approval

Shared Goals:
  Create family challenge
  Progress bars for each member
  Leaderboard within family
  Celebrate completion together (shared notification)
```

### 7.17 KIDS ZONE SCREEN

```
Bright, colorful, playful design (completely different from rest of app)
Background: White with colorful Islamic pattern borders
Large rounded corners everywhere
Friendly illustrated characters throughout

Sections:
  📚 Stories (Prophets' stories with illustrations)
  🔤 Arabic Learning (animated letters)
  🎮 Islamic Quizzes (gamified, sound effects)
  🎵 Nasheeds (Islamic songs for kids)
  🌟 Achievements (sticker collection)

Stories Screen:
  Beautiful illustrated cards for each prophet
  Story read-aloud audio
  Page-by-page with illustrations

Arabic Letters:
  Large letter display
  Tap to hear pronunciation
  Tracing exercise (finger trace on screen)
  Stars reward for completion

Quiz Game:
  Multiple choice with colorful options
  Sound effect on correct/wrong
  Score counter
  Final confetti on completion
```

### 7.18 GOALS & ACHIEVEMENTS SCREEN

```
Header: Current streak + XP points

Goals Section:
  Active goals list
  Each goal card:
    Icon + title + progress bar + due date
    Tap: detail with history
  "Add Goal" FAB button

Goal Creation:
  Goal type: Prayer / Quran / Dhikr / Learning / Charity
  Target: e.g., Read 5 pages/day
  Duration: Daily / Weekly / Monthly / Custom

Achievements Gallery:
  Badge grid (like game achievements)
  Locked badges: blurred silhouette with "???"
  Unlocked: full color with unlock date
  Categories: Prayer, Quran, Ramadan, Learning, Streak

Badge Examples:
  🕌 "Prayer Warrior" — Complete all 5 prayers 7 days in a row
  📖 "Quran Starter" — Read first 10 pages
  🔥 "On Fire" — 30 day streak
  ⭐ "Ramadan Hero" — Complete all Ramadan goals
  💎 "Diamond Reciter" — Listen to complete Quran

Notification when badge unlocks: Full-screen Lottie animation
```

---

## ═══════════════════════════════════════
## PART 8 — FIREBASE ARCHITECTURE
## ═══════════════════════════════════════

### 8.1 Firestore Schema (complete)

```
Collection: users
Document: {uid}
  - email: string
  - displayName: string
  - photoURL: string
  - gender: 'male' | 'female'
  - madhab: 'hanafi' | 'shafi' | 'maliki' | 'hanbali'
  - calculationMethod: string
  - language: string
  - countryCode: string
  - city: string
  - timezone: string
  - isGuest: boolean
  - isPremium: boolean
  - subscriptionExpiry: timestamp | null
  - createdAt: timestamp
  - lastActiveAt: timestamp
  - fcmToken: string
  - notificationsEnabled: boolean
  - appVersion: string

Collection: daily_progress
Document: {uid}/dates/{YYYY-MM-DD}
  - fajrPrayed: boolean
  - dhuhrPrayed: boolean
  - asrPrayed: boolean
  - maghribPrayed: boolean
  - ishaPrayed: boolean
  - quranPagesRead: number
  - tasbeehCount: number
  - goalsCompleted: number
  - totalGoals: number
  - date: timestamp

Collection: prayer_logs
Document: {uid}/logs/{auto-id}
  - prayerName: string
  - prayedAt: timestamp
  - wasQaza: boolean
  - method: 'onTime' | 'late' | 'qaza'
  - location: geopoint

Collection: quran_progress
Document: {uid}
  - lastReadSurah: number
  - lastReadAyah: number
  - lastReadAt: timestamp
  - completionCount: number
  Map: surahProgress {surahNumber: {read: boolean, percentComplete: double}}

Collection: quran_bookmarks
Document: {uid}/bookmarks/{auto-id}
  - surahNumber: number
  - ayahNumber: number
  - note: string
  - createdAt: timestamp
  - color: string

Collection: quran_notes
Document: {uid}/notes/{auto-id}
  - surahNumber: number
  - ayahNumber: number
  - note: string
  - updatedAt: timestamp

Collection: tasbeeh_sessions
Document: {uid}/sessions/{auto-id}
  - dhikrType: string ('subhanallah' | 'alhamdulillah' | 'allahuakbar' | 'custom')
  - customText: string | null
  - count: number
  - target: number
  - completedAt: timestamp | null
  - duration: number (seconds)

Collection: goals
Document: {uid}/goals/{auto-id}
  - title: string
  - type: string
  - target: number
  - unit: string
  - frequency: 'daily' | 'weekly' | 'monthly'
  - startDate: timestamp
  - endDate: timestamp | null
  - isActive: boolean
  - createdAt: timestamp

Collection: achievements
Document: {uid}/unlocked/{achievementId}
  - unlockedAt: timestamp
  - progress: number

Collection: family_groups
Document: {groupId}
  - adminUid: string
  - groupName: string
  - members: array<{uid, role: 'parent'|'child', joinedAt}>
  - createdAt: timestamp
  - inviteCode: string

Collection: ai_chat_history
Document: {uid}/chats/{auto-id}
  - messages: array<{role: 'user'|'assistant', content: string, timestamp}>
  - title: string
  - createdAt: timestamp

Collection: ramadan_progress
Document: {uid}/{hijriYear}
  - fastingLog: map<{dayNumber: {sehriDone, iftarDone, fasted}}>
  - quranGoal: number
  - charityGoal: number
  - charityDone: number
  - journalEntries: array

Collection: zakat_reports
Document: {uid}/reports/{auto-id}
  - year: number
  - assets: map<{cash, gold, silver, business, investments, receivables}>
  - liabilities: number
  - netWealth: number
  - zakatAmount: number
  - nisabMet: boolean
  - calculatedAt: timestamp

Collection: notifications (global)
Document: {auto-id}
  - title: string
  - body: string
  - type: string
  - targetAll: boolean
  - targetUids: array<string>
  - scheduledAt: timestamp
  - sentAt: timestamp | null

Collection: community_posts
Document: {auto-id}
  - authorUid: string
  - authorName: string
  - content: string
  - type: 'question' | 'share' | 'event'
  - likes: number
  - commentsCount: number
  - createdAt: timestamp
  - isApproved: boolean
```

### 8.2 Firebase Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can only read/write their own documents
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /daily_progress/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /prayer_logs/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /quran_progress/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /quran_bookmarks/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /community_posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.authorUid == request.auth.uid;
      allow update, delete: if request.auth != null && resource.data.authorUid == request.auth.uid;
    }
    
    match /family_groups/{groupId} {
      allow read: if request.auth != null && request.auth.uid in resource.data.members[*].uid;
      allow create: if request.auth != null;
      allow update: if request.auth != null && request.auth.uid == resource.data.adminUid;
    }
    
    match /notifications/{document=**} {
      allow read: if request.auth != null;
      allow write: if false; // Only admin SDK
    }
  }
}
```

---

## ═══════════════════════════════════════
## PART 9 — SERVICES (BUILD COMPLETE)
## ═══════════════════════════════════════

### PrayerTimeService
```dart
// Uses adhan package
// Inputs: latitude, longitude, calculation method, madhab
// Outputs: PrayerTimes object with all 5 prayers + Sunrise
// Methods:
//   - getPrayerTimes(date) → PrayerTimes
//   - getNextPrayer() → {name, time, minutesUntil}
//   - scheduleNotifications() — schedules all 5 prayer alarms
//   - calculateQiblaDirection(lat, lon) → double (degrees)
```

### AdhanService
```dart
// Uses just_audio
// Manages: play, pause, stop adhan audio
// Assets: multiple adhan mp3 files (bundled + user-selectable)
// Handles: audio session, interruptions, background play
// Methods:
//   - playAdhan(adhanType)
//   - stopAdhan()
//   - previewAdhan(adhanType)
```

### NotificationService
```dart
// Uses firebase_messaging + flutter_local_notifications
// Types:
//   - Prayer notifications (scheduled, daily)
//   - Daily ayah (random time morning)
//   - Daily hadith
//   - Goal reminders
//   - Ramadan sehri/iftar alerts
//   - Streak endangered reminder
// Methods:
//   - initialize()
//   - schedulePrayerNotifications(prayerTimes)
//   - scheduleRamadanNotifications(sehri, iftar)
//   - sendGoalReminder(goalName)
//   - cancelAll()
//   - updateFcmToken()
```

### AIService
```dart
// Uses google_generative_ai
// Model: gemini-1.5-flash (fast, cost effective)
// Features:
//   - sendMessage(prompt, history) → Stream<String> (streaming response)
//   - searchQuranReference(topic) → List<VerseReference>
//   - searchHadithReference(topic) → List<HadithReference>
//   - saveHistory(messages) → saves to Firestore
// System instructions built-in
// Content filtering: reject non-Islamic queries gracefully
```

### LocationService
```dart
// Uses geolocator
// Methods:
//   - getCurrentPosition() → Position
//   - getCityName(lat, lon) → String (via geocoding)
//   - requestPermission() → bool
//   - getStoredLocation() → Position (from Hive cache)
// Caching: store last known position in Hive
```

### CacheService (Hive)
```dart
// Hive boxes:
//   - settings: user preferences
//   - prayer_cache: cached prayer times (7 days)
//   - quran_cache: downloaded quran data
//   - hadith_cache: hadith collection data
//   - user_cache: user profile
// Methods: get, set, delete, clear per box
// Auto-expiry: check timestamp on retrieval
```

---

## ═══════════════════════════════════════
## PART 10 — ANIMATIONS SPECIFICATION
## ═══════════════════════════════════════

### Required Lottie Animations (download from LottieFiles.com):
```
1. mosque_loading.json — mosque silhouette for splash/loading
2. prayer_success.json — celebration on prayer completion
3. quran_reading.json — open book animation
4. achievement_unlock.json — trophy/badge reveal
5. streak_fire.json — fire animation for streak
6. ramadan_moon.json — crescent moon for Ramadan
7. stars_night.json — night sky for Isha/Fajr
8. confetti.json — celebration burst
9. ai_thinking.json — dots/thinking animation for AI chat
10. compass_calibrate.json — figure-8 calibration guide
```

### Page Transitions:
```dart
// Implement custom GetPageTransition for each route type:

// Main tabs: FadeTransition (duration: 300ms)
// Feature screens: SlideTransition from right (duration: 350ms)
// Quran reader: Scale + Fade combined (duration: 400ms)
// Modal sheets: Slide from bottom (duration: 400ms)
// Achievement unlock: Full-screen scale from center (duration: 600ms)
```

### Micro-interactions:
```dart
// All buttons: scale to 0.96 on press, back to 1.0 on release
// Card hover (web): subtle elevation increase
// Prayer check: ripple + scale + color fill animation
// Bookmark: heart fill animation (red pulse)
// Copy: icon morphs from copy to checkmark
// Refresh: rotation animation
// Tab switch: content fades out and in
// Scroll to top: button appears with scale-in animation
```

---

## ═══════════════════════════════════════
## PART 11 — LOCALIZATION (6 LANGUAGES)
## ═══════════════════════════════════════

```json
// en.json (sample keys — build complete)
{
  "app_name": "Deen Daily",
  "welcome": "Assalamu Alaikum",
  "prayer": {
    "fajr": "Fajr",
    "dhuhr": "Dhuhr",
    "asr": "Asr",
    "maghrib": "Maghrib",
    "isha": "Isha",
    "next_prayer": "Next Prayer",
    "prayer_center": "Prayer Center"
  },
  "quran": {
    "read_quran": "Read Quran",
    "surah": "Surah",
    "juz": "Juz",
    "verse": "Verse"
  }
}
```

RTL Support:
- Wrap root with `Directionality(textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr)`
- All layouts must flip correctly for Arabic/Urdu
- Arabic font used only for Arabic/Urdu language settings
- Numbers: Arabic-Indic numerals for Arabic locale

---

## ═══════════════════════════════════════
## PART 12 — ICONS SPECIFICATION
## ═══════════════════════════════════════

**NEVER use Flutter's built-in Icons class.**

Download and bundle as SVG assets:

```
assets/icons/
├── nav/
│   ├── home.svg
│   ├── quran.svg
│   ├── worship.svg
│   ├── learn.svg
│   └── community.svg
├── prayer/
│   ├── fajr.svg
│   ├── dhuhr.svg
│   ├── asr.svg
│   ├── maghrib.svg
│   └── isha.svg
├── features/
│   ├── qibla.svg
│   ├── tasbeeh.svg
│   ├── hadith.svg
│   ├── dua.svg
│   ├── zakat.svg
│   ├── mosque.svg
│   ├── family.svg
│   ├── ai.svg
│   ├── ramadan.svg
│   ├── hajj.svg
│   ├── calendar.svg
│   └── kids.svg
├── actions/
│   ├── bookmark.svg
│   ├── share.svg
│   ├── play.svg
│   ├── pause.svg
│   ├── download.svg
│   ├── search.svg
│   ├── settings.svg
│   └── notification.svg
```

Sources: Solar Icons set (Figma/npm) or Phosphor Icons — consistent style throughout.

---

## ═══════════════════════════════════════
## PART 13 — THEMES IMPLEMENTATION
## ═══════════════════════════════════════

```dart
// lib/themes/app_theme.dart

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      background: AppColors.lightBg,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.lightBg,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    cardTheme: CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
    ),
    fontFamily: 'Inter',
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
      background: AppColors.darkBg,
      surface: AppColors.darkCard,
    ),
    scaffoldBackgroundColor: AppColors.darkBg,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    cardTheme: CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppColors.darkCard,
    ),
  );

  static ThemeData ramadanTheme = ThemeData(
    // Deep warm dark theme: burgundy/brown tones
    // Special crescent moon elements everywhere
    // Gold accents more prominent
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFD4AF37),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF1A0A00),
  );

  static ThemeData eidTheme = ThemeData(
    // Celebratory: green + gold
    // Stars and geometric patterns in background
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ),
  );
}
```

---

## ═══════════════════════════════════════
## PART 14 — ROUTES & NAVIGATION
## ═══════════════════════════════════════

```dart
// lib/routes/app_routes.dart
abstract class Routes {
  static const SPLASH = '/splash';
  static const ONBOARDING = '/onboarding';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const HOME = '/home';
  static const PRAYER = '/prayer';
  static const QIBLA = '/qibla';
  static const QURAN = '/quran';
  static const QURAN_READER = '/quran/reader';
  static const HIFZ = '/hifz';
  static const HADITH = '/hadith';
  static const DUAS = '/duas';
  static const TASBEEH = '/tasbeeh';
  static const LEARNING = '/learning';
  static const AI_ASSISTANT = '/ai-assistant';
  static const RAMADAN = '/ramadan';
  static const HAJJ = '/hajj';
  static const ZAKAT = '/zakat';
  static const FAMILY = '/family';
  static const COMMUNITY = '/community';
  static const MOSQUE_FINDER = '/mosque-finder';
  static const KIDS = '/kids';
  static const CALENDAR = '/calendar';
  static const GOALS = '/goals';
  static const PROFILE = '/profile';
  static const SETTINGS = '/settings';
}
```

---

## ═══════════════════════════════════════
## PART 15 — MODELS (complete with Hive + JSON)
## ═══════════════════════════════════════

Build all models with:
- `@HiveType` + `@HiveField` annotations for offline storage
- `fromJson` / `toJson` for Firestore
- `copyWith` method
- `==` and `hashCode` override
- Null-safety throughout

Key models to build:
```
UserModel, UserProfileModel, DailyProgressModel,
PrayerTimeModel, PrayerLogModel, QuranSurahModel,
QuranAyahModel, QuranBookmarkModel, QuranNoteModel,
HadithModel, HadithCollectionModel, DuaModel,
DuaCategoryModel, TasbeehSessionModel, GoalModel,
GoalProgressModel, AchievementModel, FamilyGroupModel,
FamilyMemberModel, RamadanProgressModel, ZakatReportModel,
HajjChecklistModel, UmrahChecklistModel, CommunityPostModel,
AIChatMessageModel, AIConversationModel, MosqueModel,
SubscriptionModel, NotificationModel, AppSettingsModel
```

---

## ═══════════════════════════════════════
## PART 16 — ADMIN PANEL (Flutter Web)
## ═══════════════════════════════════════

```
Separate Flutter Web project or web target of same project

Authentication: Firebase Admin SDK (separate admin email required)

Dashboard Overview:
  Total users | DAU | MAU
  Premium subscribers
  Revenue (from in-app purchases)
  Active now (real-time Firestore count)
  Charts: user growth, feature usage

Users Section:
  Searchable, filterable data table
  User detail drawer (profile, progress, subscription)
  Ban/unban user
  Send push notification to specific user

Content Management:
  Approve/reject community posts
  Pin/unpin announcements
  Manage featured duas/hadiths

Push Notifications:
  Send to all / specific user / user segment
  Schedule notification
  View sent history

Analytics:
  Feature usage breakdown (prayer vs quran vs AI etc.)
  Retention cohorts
  Geographic distribution (map)

Subscriptions:
  Active subscriptions list
  Revenue charts
  Coupon/promo management

Design: Professional dark SaaS admin UI
  Use: data_table_2, fl_chart, syncfusion charts
```

---

## ═══════════════════════════════════════
## PART 17 — SUBSCRIPTION SYSTEM
## ═══════════════════════════════════════

```
Free tier:
  Basic prayer times, limited Quran, basic duas, tasbeeh

Premium ($4.99/month or $29.99/year):
  Full Quran with audio + downloads
  AI Assistant unlimited
  Hifz tracker
  Advanced analytics
  Family mode
  No ads

Premium paywall screen:
  Beautiful gradient background
  Feature comparison list
  Annual plan highlighted (best value badge)
  Monthly option below
  Restore purchase button
  Privacy/Terms links

Uses: in_app_purchase package
  - Google Play Billing
  - Apple App Store IAP
  - Validate receipts via Firebase Cloud Functions
  - Store subscription in Firestore
```

---

## ═══════════════════════════════════════
## PART 18 — PERFORMANCE REQUIREMENTS
## ═══════════════════════════════════════

```
- App startup: < 3 seconds to home screen
- Screen navigation: < 200ms transition
- Quran loading: immediate (from Hive cache)
- Prayer times: offline-first (cached for 7 days)
- All lists: lazy-load with pagination (20 items/page)
- Images: CachedNetworkImage with placeholder shimmer
- Firestore: offline persistence enabled
- Avoid rebuilds: use Obx only where needed, avoid wrapping entire screens
- Heavy computation: use compute() for background isolates
- Audio: preload next verse during current verse playback
```

---

## ═══════════════════════════════════════
## PART 19 — TESTING
## ═══════════════════════════════════════

```
Unit Tests:
  - ZakatCalculator logic
  - PrayerTimeCalculation
  - HijriDateConverter
  - Input validators

Widget Tests:
  - GlassCard renders correctly
  - PrayerCountdownWidget updates
  - QuranReader scrolls properly

Integration Tests:
  - Full auth flow
  - Prayer logging flow
  - Quran reading flow
```

---

## ═══════════════════════════════════════
## PART 20 — FINAL BUILD INSTRUCTIONS
## ═══════════════════════════════════════

### main.dart
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  // Register all Hive adapters
  await EasyLocalization.ensureInitialized();
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'), Locale('ar'), Locale('ur'),
        Locale('tr'), Locale('id'), Locale('fr'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const DeenDailyApp(),
    ),
  );
}

class DeenDailyApp extends StatelessWidget {
  const DeenDailyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Deen Daily',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialBinding: InitialBinding(),
      initialRoute: Routes.SPLASH,
      getPages: AppPages.routes,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        ScreenUtil.init(context, designSize: const Size(390, 844));
        return child!;
      },
    );
  }
}
```

---

## FINAL CHECKLIST FOR AI BUILDER:

- [ ] Every screen matches UI specification above
- [ ] No `setState` anywhere in the codebase
- [ ] No `MaterialApp` — only `GetMaterialApp`
- [ ] All state in Rx variables
- [ ] All colors from `AppColors`
- [ ] All icons are SVG, none from Icons class
- [ ] All loading states use Shimmer
- [ ] All buttons have press animations + haptics
- [ ] Arabic text always uses NotoNaskhArabic font
- [ ] All API calls have error handling with user-friendly messages
- [ ] Prayer times work offline (Hive cache)
- [ ] Quran works offline (Hive + bundled data)
- [ ] Firestore security rules in place
- [ ] Firebase App Check configured
- [ ] All screens have dark mode support
- [ ] RTL layout works for Arabic/Urdu
- [ ] 6 languages complete in JSON files
- [ ] Tests written for core logic
- [ ] Admin panel functional

---

**END OF PROMPT — Build Deen Daily to world-class standard. No shortcuts. No stubs. Production-ready.**
