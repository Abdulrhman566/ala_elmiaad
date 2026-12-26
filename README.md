<div align="center">

<img src="assets/icon/app_icon.png" alt="Ala Elmiaad icon" width="110" />

# على الميعاد · Ala Elmiaad

**Track your car & motorcycle maintenance and get reminded before it's due.**

تطبيق Flutter لمتابعة صيانة العربيات والموتوسيكلات، وتذكير قبل المعاد.

![Flutter](https://img.shields.io/badge/Flutter-3.47%2B-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13%2B-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase&logoColor=black)
![State](https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-6A1B9A)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20Offline--first-455A64)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20Web-3DDC84?logo=android&logoColor=white)
![i18n](https://img.shields.io/badge/Languages-العربية%20%7C%20English-0D4F3C)

<img src="docs/screenshots/cover.jpeg" alt="Ala Elmiaad cover" width="100%" />

[المميزات / Features](#المميزات--features) ·
[لقطات الشاشة / Screenshots](#لقطات-الشاشة--screenshots) ·
[المعمارية / Architecture](#المعمارية--architecture) ·
[البدء السريع / Getting Started](#البدء-السريع--getting-started)

</div>

---

## المحتويات / Table of Contents

- [نظرة عامة / Overview](#نظرة-عامة--overview)
- [لقطات الشاشة / Screenshots](#لقطات-الشاشة--screenshots)
- [المميزات / Features](#المميزات--features)
- [التقنيات / Tech Stack](#التقنيات--tech-stack)
- [المعمارية / Architecture](#المعمارية--architecture)
- [إزاي التذكير بيتحسب / How reminders work](#إزاي-التذكير-بيتحسب--how-reminders-work)
- [البدء السريع / Getting Started](#البدء-السريع--getting-started)
- [بناء APK / Build APK](#بناء-apk--build-apk)
- [حل المشاكل الشائعة / Troubleshooting](#حل-المشاكل-الشائعة--troubleshooting)
- [حدود معروفة / Known Limitations](#حدود-معروفة--known-limitations)
- [خطط مستقبلية / Roadmap](#خطط-مستقبلية--roadmap)
- [المطوّر / Author](#المطوّر--author)

---

## نظرة عامة / Overview

**على الميعاد** بيحل مشكلة بسيطة: **صيانة العربية بتتنسي.** بتسجّل مركباتك، وتحدد خطة لكل نوع صيانة (كل كام كيلومتر و/أو كل كام شهر)، والتطبيق يحسب المعاد الجاي ويبعتلك إشعار قبل ما تتأخر.

**Ala Elmiaad** ("On Time") is an offline-first Flutter app. You add vehicles, define maintenance plans by kilometers and/or months, and the app computes what's due and notifies you ahead of time.

> مشروع تخرج كورس Flutter، الطالب **عبدالرحمن أيمن**.

### أبرز النقاط / Highlights

| الميزة / Highlight | التفاصيل / Details |
|---|---|
| 📴 **Offline-first** | كل حاجة بتتحفظ محليًا الأول (Hive) وبتتزامن مع Firestore لما النت يرجع |
| 🧱 **Clean Architecture** | `presentation` / `domain` / `data` لكل feature، والـ domain من غير Flutter ولا Firebase |
| 🔔 **تذكير ذكي** | بالكيلومترات أو بالشهور، وأي واحد فيهم يكفي |
| 🗺️ **مجاني بالكامل** | خريطة OpenStreetMap من غير API key ولا فيزا |
| 🌍 **ثنائي اللغة** | عربي RTL وإنجليزي LTR، والاختيار بيتحفظ في الحساب |

---

## لقطات الشاشة / Screenshots

<div align="center">
<table>
  <tr>
    <td align="center"><img src="docs/screenshots/الشاشة%20الرئيسية.jpeg" width="220" alt="Dashboard"/><br/><sub>الرئيسية · Dashboard</sub></td>
    <td align="center"><img src="docs/screenshots/جراج.jpeg" width="220" alt="Garage"/><br/><sub>الجراج · Garage</sub></td>
    <td align="center"><img src="docs/screenshots/سجل%20صيانة.jpeg" width="220" alt="Maintenance history"/><br/><sub>سجل الصيانة · History</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/reminders.jpeg" width="220" alt="Reminders"/><br/><sub>التذكيرات · Reminders</sub></td>
    <td align="center"><img src="docs/screenshots/مراكز%20الصيانة.jpeg" width="220" alt="Service centers map"/><br/><sub>مراكز الصيانة · Map</sub></td>
  </tr>
</table>
</div>

---

## المميزات / Features

<details open>
<summary><b>👤 الحساب / Account</b></summary>

- تسجيل حساب بالإيميل وكلمة السر، ودخول وخروج (Firebase Auth).
- الجلسة محفوظة، فبتدخل على طول لما تفتح التطبيق تاني.
- اللغة المختارة بتتخزن في بروفايل المستخدم وبترجع معاك على أي جهاز.
</details>

<details>
<summary><b>🚗 المركبات / Vehicles</b></summary>

- الجراج: عربية أو موتوسيكل (النوع، الماركة، الموديل، سنة الصنع، العداد، رقم اللوحة اختياري).
- أكتر من مركبة، ومركبة **نشطة** واحدة؛ كل التابات بتشتغل عليها، والتبديل من الرئيسية.
- تحديث العداد في أي وقت، والتذكيرات بتتحسب من جديد فورًا.
</details>

<details>
<summary><b>🛠️ خطط الصيانة / Maintenance plans</b></summary>

- خطة لكل نوع: زيت، فلتر زيت، فلتر هوا، فرامل، كاوتش، بطارية، سلسلة (للموتوسيكل)، وأخرى.
- التكرار بالكيلومترات و/أو بالشهور، وأي واحد فيهم يكفي لوحده.
- قوالب جاهزة لكل نوع مركبة، بتتضاف بضغطة وتتعدّل بعدها.
</details>

<details>
<summary><b>📒 سجل الصيانة / History</b></summary>

- تسجيل صيانة بالتاريخ والتكلفة وقراءة العداد وملاحظات، مع التعديل والحذف.
- تسجيل صيانة بيخلّي خطة النوع ده تبدأ العدّ من جديد.
- فلترة بالمركبة والنوع والفترة (الشهر ده / آخر 3 شهور / السنة دي / كل الفترات).
- إجمالي التكلفة للفترة، وإجمالي لكل شهر في قايمة مجمّعة.
</details>

<details>
<summary><b>🔔 التذكيرات والإشعارات / Reminders & notifications</b></summary>

- تذكير واحد لكل خطة، بيتحسب من آخر صيانة + التكرار.
- حالة لكل تذكير: **سليم / قريب / متأخر** مع الأيام أو الكيلومترات الباقية.
- تختار التنبيه قبل كام يوم وكام كم، وتقدر تقفل التذكير أو تعلّمه "تمت".
- إشعار قبل المعاد وإشعار يوم المعاد الساعة 9 الصبح، وفيهم زرارين: **"تمت"** و**"ذكّرني بكرة"**.
- إشعار فوري لما حالة التذكير تسوء (مهم لتذكير الكيلومترات).
</details>

<details>
<summary><b>🗺️ الخريطة / Map</b></summary>

- مراكز خدمة على **OpenStreetMap** عن طريق `flutter_map`، من غير API key ولا فيزا.
- موقعك الحالي (نقطة زرقا) وزرار للرجوع له، ومسافة كل مركز عنك، والأقرب أولًا.
- بحث بالاسم أو المنطقة، وفلتر عربية/موتوسيكل، وتفاصيل المركز في bottom sheet.
- لو الموقع مقفول، الخريطة بتفضل شغالة والبحث اليدوي بيكفي.
</details>

<details>
<summary><b>🎨 الشكل واللغة / UI & i18n</b></summary>

- Material 3، خط Cairo، ووضع نهار/ليل بيتبع الجهاز.
- عربي RTL وإنجليزي LTR، والتبديل من زرار اللغة، والاختيار بيتحفظ.
</details>

---

## التقنيات / Tech Stack

| المجال / Area | الأداة / Tool |
|---|---|
| Framework | Flutter **3.47+**, Dart **3.13+** |
| State management | `bloc`, `flutter_bloc` (Cubit / Bloc), `equatable` |
| Dependency injection | `get_it` + `injectable` + `injectable_generator` |
| Local storage | `hive`, `hive_flutter` (box per entity + settings box) |
| Backend | Firebase Auth, Cloud Firestore |
| Map | `flutter_map` + `latlong2` (OpenStreetMap tiles) |
| Location | `geolocator` |
| Notifications | `flutter_local_notifications` |
| i18n | `intl`, `flutter_localizations` (gen-l10n, ARB) |
| UI | Material 3, `google_fonts` (Cairo) |

---

## المعمارية / Architecture

**Feature-first Clean Architecture**: كل feature متقسمة `presentation` / `domain` / `data`، والكود المشترك في `lib/core`.

```mermaid
flowchart LR
    UI["Presentation<br/>Pages + Cubit/Bloc"] --> UC["Domain<br/>Use cases + Entities"]
    UC --> REPO["Repository interfaces"]
    IMPL["Data<br/>Repository impl"] -. implements .-> REPO
    IMPL --> HIVE[("Hive<br/>local")]
    IMPL --> FS[("Firestore<br/>cloud")]
    SYNC["SyncService"] -- reads unsynced --> HIVE
    SYNC -- pushes pending --> FS
```

```
lib/
├── core/        # DI، router، theme، l10n، sync، storage، error، widgets
├── features/
│   ├── auth/         # تسجيل الدخول والحساب
│   ├── vehicles/     # الجراج والمركبة النشطة
│   ├── maintenance/  # الخطط والسجل والإحصائيات
│   ├── reminders/    # حساب التذكيرات والإشعارات
│   ├── map/          # مراكز الخدمة
│   └── home/         # الرئيسية
├── l10n/        # app_en.arb, app_ar.arb + الملفات المولّدة
└── main.dart
```

| الطبقة / Layer | المسؤولية / Responsibility |
|---|---|
| **domain** | entities + repository interfaces + use cases + منطق خالص (حساب التذكير، فلترة السجل، القوالب). مفيش Flutter ولا Firebase هنا |
| **data** | models + repository implementations + data sources (Firebase / Hive) |
| **presentation** | صفحات + widgets + Cubit/Bloc. بتتكلم مع domain بس |

### Offline-first

1. أي كتابة بتروح **Hive** الأول بـ `synced = false`.
2. بعدها بتحاول تروح **Firestore**.
3. اللي فشل بيتزامن لما النت يرجع، والمسح بيتسجّل كـ *pending delete* لحد ما Firestore يأكده.
4. `SyncBanner` بيوري عدد التغييرات المستنية، و`SyncService` بينسّق كل الكيانات.

### Dependency Injection

كل حاجة متسجلة بـ `@injectable` / `@lazySingleton`، والتجميع في `configureDependencies()` اللي بيتنده في `main`. ملف `injection.config.dart` بيتولّد بـ `build_runner`.

---

## إزاي التذكير بيتحسب / How reminders work

```text
due date = lastServiceDate     + intervalMonths
due km   = lastServiceOdometer + intervalKm
```

| الحالة / Status | الشرط / Condition |
|---|---|
| 🔴 **متأخر / Overdue** | أي واحد من الاتنين (التاريخ أو الكيلومترات) عدّى |
| 🟠 **قريب / Soon** | دخلت في نافذة التنبيه اللي اخترتها (أيام أو كم) |
| 🟢 **سليم / OK** | غير كده |

تحديث العداد أو تسجيل صيانة بيعيد الحساب فورًا ويحدّث الإشعارات.

---

## البدء السريع / Getting Started

### المتطلبات / Prerequisites

- Flutter **3.47+** (`flutter doctor` لازم يطلع سليم)
- Android Studio أو VS Code
- Android SDK Platform **37** (`platforms/android-37.0`)
- حساب Firebase (لو هتستخدم مشروعك الخاص)

### 1. كلّون المشروع

```bash
git clone https://github.com/Abdulrhman566/<REPO_NAME>.git
cd <REPO_NAME>
```

> **مهم على ويندوز:** حط المشروع في مسار قصير من غير مسافات وعلى **نفس الدرايف** بتاع Pub Cache (غالبًا `C:\dev\...`). لو المشروع على درايف تاني، Kotlin incremental compiler بيفشل بخطأ `different roots`.

### 2. نزّل الـ packages وولّد الكود

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build
```

- `gen-l10n` بيولّد ملفات الترجمة من `lib/l10n/*.arb`.
- `build_runner` بيولّد `injection.config.dart`.
- لو `build_runner` قديم عندك، ضيف `--delete-conflicting-outputs` (النسخ الجديدة بتتجاهله).

### 3. Firebase

الريبو فيه `android/app/google-services.json` و`lib/firebase_options.dart`. لو عملت fork بمشروع Firebase بتاعك:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

وبعدين من Firebase Console:

1. فعّل **Authentication → Email/Password**.
2. أنشئ **Firestore Database**.
3. انشر القواعد من ملف `firestore.rules`.

> الـ `applicationId` في `android/app/build.gradle.kts` لازم يطابق `package_name` جوه `google-services.json`.

### 4. شغّل

```bash
flutter run                 # على الجهاز المتوصل
flutter run -d chrome       # على الويب (من غير إشعارات)
```

<details>
<summary><b>⚙️ إعدادات أندرويد / Android setup</b></summary>

في `android/app/src/main/AndroidManifest.xml`، **جوه `<manifest>` وقبل `<application>`**:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
```

وفي `android/app/build.gradle.kts` (لأن `flutter_local_notifications` بيحتاجهم):

```kotlin
android {
    compileSdk = 37
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }
    defaultConfig { minSdk = 23 }
}

// برّه كتلة android { }
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}
```

</details>

---

## بناء APK / Build APK

```bash
flutter clean
flutter pub get
flutter build apk --release
# الناتج: build/app/outputs/flutter-apk/app-release.apk
```

لملفات أصغر حسب معمارية المعالج:

```bash
flutter build apk --release --split-per-abi
```

> البناء بيوقّع بمفتاح debug، وده كفاية للتجربة والتسليم. لو هترفع على Google Play، أنشئ keystore خاص بيك واستخدم `flutter build appbundle --release`.

---

## حل المشاكل الشائعة / Troubleshooting

<details>
<summary><b>أخطاء الكود والتوليد / Code & generation</b></summary>

| المشكلة / Problem | الحل / Fix |
|---|---|
| `Target of URI doesn't exist: package:flutter/material.dart` | المشروع مش Flutter project أو `flutter pub get` ما اتعملش |
| `The getter '...' isn't defined for the type 'AppLocalizations'` | `flutter gen-l10n` ثم `Dart: Restart Analysis Server`. وتأكد إن `flutter: generate: true` في `pubspec.yaml` وإن `l10n.yaml` موجود |
| `Attempted to generate localizations code without having the flutter: generate flag turned on` | ضيف `generate: true` تحت `flutter:` في `pubspec.yaml` |
| `injection.config.dart` مش موجود | `dart run build_runner build` |
| `Classes can only extend other classes` | ملف ناقص أو import غلط (مثلًا `MapTypeAdapter` أو `VehicleEntity`). تأكد إن كل الملفات موجودة |
| شاشة حمرا `Cannot read properties` على Chrome | شغّل على أندرويد، لأن التطبيق مبني للموبايل أساسًا |
</details>

<details>
<summary><b>أخطاء البناء / Build</b></summary>

| المشكلة / Problem | الحل / Fix |
|---|---|
| `Could not close incremental caches` / `different roots` (ويندوز) | انقل المشروع لنفس درايف Pub Cache، أو ضيف `kotlin.incremental=false` في `android/gradle.properties` |
| `compiles against Android SDK 37` | `compileSdk = 37` في `android/app/build.gradle.kts`، وثبّت API 37 من SDK Manager |
| `requires core library desugaring to be enabled` | فعّل `isCoreLibraryDesugaringEnabled` وضيف `coreLibraryDesugaring(...)` |
| `No matching client found for package name` | `applicationId` لازم يطابق `package_name` في `google-services.json`، أو أعد `flutterfire configure` |
| الخريطة فاضية/رمادية في الـ release | تأكد من صلاحية `INTERNET` في `AndroidManifest.xml` الأساسي |
| التطبيق بيقفل عند التشغيل | تأكد إن `firebase_options.dart` فيه قيم حقيقية مش `REPLACE_ME` |
</details>

---

## حدود معروفة / Known Limitations

- **مراكز الخدمة بيانات تجريبية:** 8 مراكز في `demo_service_centers.dart` عشان الخريطة تشتغل من غير باك إند. بتتمسح تلقائيًا أول ما تضيف مراكز حقيقية في collection اسمه `service_centers` في Firestore.
- **الإشعارات مش دقيقة التوقيت:** بتتجدول بـ `AndroidScheduleMode.inexactAllowWhileIdle`، فالنظام ممكن يأخرها شوية حسب البطارية (مقصود، علشان مفيش إذن exact alarm).
- **الإشعارات مش شغالة على الويب:** `flutter_local_notifications` مش بيدعم الويب.
- **تذكير الكيلومترات:** بيعتمد على العداد اللي بتحدّثه بإيدك، مش على قراءة من العربية.
- **سيرفر OpenStreetMap العام:** مناسب لمشروع تخرج، لكن لو التطبيق اتنشر بمستخدمين كتير، استخدم مزوّد tiles تاني حسب [سياسة OSM](https://operations.osmfoundation.org/policies/tiles).

---

## خطط مستقبلية / Roadmap

- [x] خريطة بنقطة موقع المستخدم وترتيب المراكز بالمسافة
- [ ] مراكز خدمة حقيقية من Firestore مع إضافة وتقييم
- [ ] تصدير سجل الصيانة PDF / CSV
- [ ] صور فواتير الصيانة
- [ ] تذكيرات بالتأمين والرخصة والفحص الدوري
- [ ] Widget tests و unit tests لمنطق حساب التذكير
- [ ] دعم iOS

---

## المطوّر / Author

**عبدالرحمن أيمن · Abdelrahman Ayman**
مشروع تخرج كورس Flutter، 2026.

- GitHub: [@Abdulrhman566](https://github.com/Abdulrhman566)
- Email: [abduayman8090@gmail.com](mailto:abduayman8090@gmail.com)

<div align="center">

⭐ لو المشروع عجبك، ادّيله star · If you like it, give it a star

</div>