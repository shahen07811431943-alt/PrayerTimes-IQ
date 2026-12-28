# مواقيتي — نسخة Flutter

نسخة Dart/Flutter ملفاً بملف من تطبيق **mawaqiti-prayer-times** (Kotlin / Jetpack Compose).

## خريطة الملفات
- `.github/workflows/android-build.yml` ← الأصل بالمسار نفسه
- `android/app/build.gradle.kts` ← `app/build.gradle.kts`
- `android/app/src/main/AndroidManifest.xml` ← `app/src/main/AndroidManifest.xml`
- `android/app/src/main/kotlin/com/mawaqiti/prayertimes/MainActivity.kt` ← غلاف Activity الذي يطلبه Flutter
- `lib/main.dart` ← `MainActivity.kt` (واجهة Dart)
- `lib/screen_designs.dart` ← `ScreenDesigns.kt`
- `android/build.gradle.kts` ← `build.gradle.kts`
- `android/gradle.properties` ← `gradle.properties`
- `android/settings.gradle.kts` ← `settings.gradle.kts`

## تحذير مهم
الأوقات الظاهرة في الشاشة الرئيسية وتبويب الشهر وعدّ الوقت المتبقي **قيم ثابتة وتجريبية من التصميم الأصلي وليست مواقيت صلاة حقيقية**. لا تعتمد عليها.

## ما لم يُشغَّل بعد
- لم يُشغَّل `flutter analyze` ولا `flutter test` ولا بناء APK.
- ملفات `gradlew` و`gradle-wrapper.properties` و`local.properties` غير موجودة في المستودع، وتُنشأ محلياً بأمر `flutter create --platforms=android .`، ثم يُعاد نسخ الملفات أعلاه فوقها.
- الأزرار (حفظ الإعدادات، تحديد الموقع، معاينة الأذان، إيقاف) بلا وظيفة كما في الأصل.
