<div align="center">

<img src="assets/icon/app_icon.png" alt="Ala Elmiaad icon" width="110" />

# على الميعاد · Ala Elmiaad

**Track your car & motorcycle maintenance and get reminded before it's due.**
تطبيق Flutter لمتابعة صيانة العربيات والموتوسيكلات، وتذكير قبل المعاد.

![Flutter](https://img.shields.io/badge/Flutter-3.47%2B-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13%2B-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase&logoColor=black)
![State](https://img.shields.io/badge/State-Bloc%20%2F%20Cubit-6A1B9A)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20Web-3DDC84?logo=android&logoColor=white)
![i18n](https://img.shields.io/badge/Languages-العربية%20%7C%20English-0D4F3C)

</div>

---

## المحتويات / Table of Contents

- [نظرة عامة / Overview](#نظرة-عامة--overview)
- [المميزات / Features](#المميزات--features)
- [لقطات الشاشة / Screenshots](#لقطات-الشاشة--screenshots)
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

**على الميعاد** بيحل مشكلة بسيطة: صيانة العربية بتتنسي. بتسجّل مركباتك، وتحدد خطة لكل نوع صيانة (كل كام كيلومتر و/أو كل كام شهر)، والتطبيق يحسب المعاد الجاي ويبعتلك إشعار قبل ما تتأخر.

**Ala Elmiaad** ("On Time") is an offline-first Flutter app. You add vehicles, define maintenance plans by kilometers and/or months, and the app computes what's due and notifies you ahead of time.

مشروع تخرج كورس Flutter، الطالب **عبدالرحمن أيمن**.

---

## المميزات / Features

<details open>
<summary><b>الحساب / Account</b></summary>

- تسجيل حساب بالإيميل وكلمة السر، ودخول وخروج (Firebase Auth).
- الجلسة محفوظة، فبتدخل على طول لما تفتح التطبيق تاني.
- اللغة المختارة بتتخزن في بروفايل المستخدم وبترجع معاك على أي جهاز.
</details>

<details open>
<summary><b>المركبات / Vehicles</b></summary>

- الجراج: عربية أو موتوسيكل (النوع، الماركة، الموديل، سنة الصنع، العداد، رقم اللوحة اختياري).
- أكتر من مركبة، ومركبة **نشطة** واحدة؛ كل التابات بتشتغل عليها، والتبديل من الرئيسية.
- تحديث العداد في أي وقت، والتذكيرات بتتحسب من جديد فورًا.
</details>

<details open>
<summary><b>خطط الصيانة / Maintenance plans</b></summary>

- خطة لكل نوع: زيت، فلتر زيت، فلتر هوا، فرامل، كاوتش، بطارية، سلسلة (للموتوسيكل)، وأخرى.
- التكرار بالكيلومترات و/أو بالشهور، وأي واحد فيهم يكفي لوحده.
- قوالب جاهزة لكل نوع مركبة، بتتضاف بضغطة وتتعدّل بعدها.
</details>

<details open>
<summary><b>سجل الصيانة / History</b></summary>

- تسجيل صيانة بالتاريخ والتكلفة وقراءة العداد وملاحظات، مع التعديل والحذف.
- تسجيل صيانة بيخلّي خطة النوع ده تبدأ العدّ من جديد.
- فلترة بالمركبة والنوع والفترة (الشهر ده / آخر 3 شهور / السنة دي / كل الفترات).
- إجمالي التكلفة للفترة، وإجمالي لكل شهر في قايمة مجمّعة.
</details>

<details open>
<summary><b>التذكيرات والإشعارات / Reminders & notifications</b></summary>

- تذكير واحد لكل خطة، بيتحسب من آخر صيانة + التكرار.
- حالة لكل تذكير: **سليم / قريب / متأخر** مع الأيام أو الكيلومترات الباقية.
- تختار التنبيه قبل كام يوم وكام كم، وتقدر تقفل التذكير أو تعلّمه "تمت".
- إشعار قبل المعاد وإشعار يوم المعاد الساعة 9 الصبح، وفيهم زرارين: **"تمت"** و**"ذكّرني بكرة"**.
- إشعار فوري لما حالة التذكير تسوء (مهم لتذكير الكيلومترات).
</details>

<details open>
<summary><b>الخريطة / Map</b></summary>

- مراكز خدمة على **OpenStreetMap** عن طريق `flutter_map`، من غير API key ولا فيزا.
- موقعك الحالي، ومسافة كل مركز عنك، وبحث بالاسم أو المنطقة، وتفاصيل في bottom sheet.
- لو الموقع مقفول، الخريطة بتفضل شغالة والبحث اليدوي بيكفي.
</details>

<details open>
<summary><b>الشكل واللغة / UI & i18n</b></summary>

- Material 3، خط Cairo، ووضع نهار/ليل بيتبع الجهاز.
- عربي RTL وإنجليزي LTR، والتبديل من زرار اللغة، والاختيار بيتحفظ.
</details>

---

## لقطات الشاشة / Screenshots

حط الصور في `docs/screenshots/` بنفس الأسماء دي. (لو الملف مش موجود، الصورة هتظهر مكسورة، فشيل الصف بتاعها.)

| | | |
|:---:|:---:|:---:|
| <img src="docs/screenshots/01-login.png" width="200"/><br/>تسجيل الدخول | <img src="docs/screenshots/02-signup.png" width="200"/><br/>إنشاء حساب | <img src="docs/screenshots/03-dashboard.png" width="200"/><br/>الرئيسية |
| <img src="docs/screenshots/04-garage.png" width="200"/><br/>الجراج | <img src="docs/screenshots/05-vehicle-form.png" width="200"/><br/>إضافة مركبة | <img src="docs/screenshots/06-plans.png" width="200"/><br/>خطط الصيانة |
| <img src="docs/screenshots/07-plan-form.png" width="200"/><br/>خطة جديدة | <img src="docs/screenshots/08-log-maintenance.png" width="200"/><br/>تسجيل صيانة | <img src="docs/screenshots/09-reminders.png" width="200"/><br/>التذكيرات |
| <img src="docs/screenshots/10-history.png" width="200"/><br/>السجل | <img src="docs/screenshots/11-map.png" width="200"/><br/>الخريطة | <img src="docs/screenshots/12-notification.png" width="200"/><br/>الإشعار |
| <img src="docs/screenshots/13-dark.png" width="200"/><br/>الوضع الليلي | <img src="docs/screenshots/14-english.png" width="200"/><br/>English (LTR) | |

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

> **ملاحظة:** `google_maps_flutter` و `material_ui` ممكن يكونوا لسه في `pubspec.yaml` لكن الكود مبقاش محتاجهم (الخريطة كلها على `flutter_map`، وودجتس Material جاية من Flutter نفسه). لو مش مستخدمين عندك، شيلهم بـ `flutter pub remove google_maps_flutter material_ui`.

---

## المعمارية / Architecture

**Feature-first Clean Architecture**: كل feature متقسمة `presentation` / `domain` / `data`، والكود المشترك في `lib/core`.

```mermaid
flowchart LR
    UI["Presentation<br/>Pages + Cubit/Bloc"] --> UC["Domain<br/>Use cases + Entities"]
    UC --> REPO["Repository interfaces"]
    REPO --> IMPL["Data<br/>Repository impl"]
    IMPL --> HIVE[("Hive<br/>local")]
    IMPL --> FS[("Firestore<br/>cloud")]
    SYNC["SyncService"] -. pushes pending .-> FS
    HIVE -. reads unsynced .-> SYNC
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
due date   = lastServiceDate + intervalMonths
due km     = lastServiceOdometer + intervalKm
```

- التذكير **متأخر** لو أي واحد من الاتنين عدّى.
- **قريب** لو دخلت في نافذة التنبيه اللي اخترتها (أيام أو كم).
- **سليم** غير كده.
- تحديث العداد أو تسجيل صيانة بيعيد الحساب فورًا ويحدّث الإشعارات.

---

## البدء السريع / Getting Started

### المتطلبات / Prerequisites

- Flutter **3.47+** (`flutter doctor` لازم يطلع سليم)
- Android Studio أو VS Code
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

### 4. شغّل

```bash
flutter run                 # على الجهاز المتوصل
flutter run -d chrome       # على الويب (من غير إشعارات)
```

### إعدادات أندرويد / Android setup

في `android/app/src/main/AndroidManifest.xml`:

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

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}
```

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

| المشكلة / Problem | الحل / Fix |
|---|---|
| `Target of URI doesn't exist: package:flutter/material.dart` | المشروع مش Flutter project أو `flutter pub get` ما اتعملش |
| `The getter '...' isn't defined for the type 'AppLocalizations'` | `flutter gen-l10n` ثم `Dart: Restart Analysis Server`. وتأكد إن `flutter: generate: true` في `pubspec.yaml` وإن `l10n.yaml` موجود |
| `Attempted to generate localizations code without having the flutter: generate flag turned on` | ضيف `generate: true` تحت `flutter:` في `pubspec.yaml` |
| `injection.config.dart` مش موجود | `dart run build_runner build` |
| `Classes can only extend other classes` | ملف ناقص أو import غلط (مثلًا `MapTypeAdapter` أو `VehicleEntity`). تأكد إن كل الملفات موجودة |
| `Could not close incremental caches` / `different roots` (ويندوز) | انقل المشروع لنفس درايف Pub Cache، أو ضيف `kotlin.incremental=false` في `android/gradle.properties` |
| `compiles against Android SDK 37` | `compileSdk = 37` في `build.gradle.kts` |
| `requires core library desugaring to be enabled` | فعّل `isCoreLibraryDesugaringEnabled` وضيف `coreLibraryDesugaring(...)` |
| الخريطة فاضية/رمادية | محتاجة نت و `INTERNET` permission في الـ manifest (خصوصًا الـ release) |
| شاشة حمرا `Cannot read properties` على Chrome | جرّب أندرويد، أو اتأكد إن مفيش حاجة بتستخدم plugin مش بيدعم الويب |
| التطبيق بيقفل عند التشغيل بعد `flutterfire configure` | تأكد إن `firebase_options.dart` فيه قيم حقيقية مش `REPLACE_ME` |

---

## حدود معروفة / Known Limitations

- **مراكز الخدمة بيانات تجريبية:** 8 مراكز في `demo_service_centers.dart` عشان الخريطة تشتغل من غير باك إند. بتتمسح تلقائيًا أول ما تضيف مراكز حقيقية في collection اسمه `service_centers` في Firestore.
- **الإشعارات مش دقيقة التوقيت:** بتتجدول بـ `AndroidScheduleMode.inexactAllowWhileIdle`، فالنظام ممكن يأخرها شوية حسب البطارية (مقصود، علشان مفيش إذن exact alarm).
- **الإشعارات مش شغالة على الويب:** `flutter_local_notifications` مش بيدعم الويب.
- **تذكير الكيلومترات:** بيعتمد على العداد اللي بتحدّثه بإيدك، مش على قراءة من العربية.
- **سيرفر OpenStreetMap العام:** مناسب لمشروع تخرج، لكن لو التطبيق اتنشر بمستخدمين كتير، استخدم مزوّد tiles تاني حسب [سياسة OSM](https://operations.osmfoundation.org/policies/tiles).

---

## خطط مستقبلية / Roadmap

- [ ] مراكز خدمة حقيقية من Firestore مع إضافة وتقييم
- [ ] نقطة موقع المستخدم + إعادة تمركز تلقائي على الخريطة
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
- Email: abduayman8090@gmail.com