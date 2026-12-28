# مواقيتي — نسخة Flutter

هذا المستودع نسخة Flutter/Dart مترجمة من تطبيق **mawaqiti-prayer-times** (Kotlin / Jetpack Compose).

## ما تمت ترجمته
- `MainActivity.kt` → `lib/main.dart`
- `ScreenDesigns.kt` (الشاشات الخمس: الرئيسية، الأذكار، القبلة، الشهر، الإعدادات) → `lib/screen_designs.dart`
- `build.gradle.kts` (الاعتماديات) → `pubspec.yaml`
- workflow البناء → `.github/workflows/android-build.yml` (يبني APK بـ Flutter)
- اختبار أولي → `test/widget_test.dart`

## ما لم يُنقل كما هو عمداً
- **المواقيت والعد التنازلي والتاريخ وزاوية القبلة**: الأصل كان قيماً ثابتة وهمية. هنا تظهر `—:—` حتى يُربط محرك حساب حقيقي موثق.
- **نصوص الأذكار**: ثلاثة نصوص فقط كما في الأصل، ويجب توثيق مصدرها وتدقيقها قبل النشر.

## ما لم يُترجم بعد
- مجلد `android/` (AndroidManifest وإعدادات Gradle الأصلية): يُنشأ بأمر `flutter create --platforms=android .` محلياً، لأن هذا المستودع لا يحتويه. بدونه لن ينجح `flutter build apk`.
- الأزرار (حفظ الإعدادات، تحديد الموقع، معاينة الأذان) ما زالت بلا وظيفة، كما في الأصل.
- لا توجد أي ميزة فعلية بعد: لا حساب مواقيت، لا أذان، لا قاعدة بيانات.

لم يتم تشغيل `flutter analyze` أو `flutter test` بعد.
