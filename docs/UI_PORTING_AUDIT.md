# تدقيق نقل واجهات «مواقيتي» إلى PrayerTimes-IQ

تاريخ التدقيق: 2026-12-25
الفرع: `ui-azkar-fidelity`

## مصادر المشروع
- المصدر الأصلي Android/Kotlin/Jetpack Compose: [moakete1](https://github.com/shahen07811431943-alt/moakete1)
- مشروع النقل Flutter/Dart: [PrayerTimes-IQ](https://github.com/shahen07811431943-alt/PrayerTimes-IQ)
- لا تُعد الواجهة منقولة 100% إلا بعد مقارنة الشاشة الأصلية والتنفيذ على جهاز/لقطة فعلية، واختبار سلوك عناصرها.

## جرد الشاشات

| الشاشة الأصلية | المصدر Kotlin | Flutter الحالي | حالة النقل |
|---|---|---|---|
| الرئيسية، العدّاد، مواقيت اليوم والتنقل | `MainActivity.kt` | `lib/app/app_shell.dart` و`lib/data/local_prayer_timetable.dart` | تنفيذ أولي؛ يلزم مطابقة دقيقة للترتيب والتفاصيل والسلوك، والتحقق من مصدر الأوقات |
| الأذكار: التصنيفات، المقدمة، التصنيف، الدعاء، البحث والمفضلة | `AzkarListScreen.kt` | `lib/app/azkar_screen.dart` + `assets/moakete/*.json` | نُقلت بيانات وهيكل أساسي؛ يلزم فحص التباعد/الأحجام/التمرير/المفضلة وحفظها ومقارنة لقطات |
| القبلة والبوصلة | `QiblaScreen.kt` | `Qibla` في `lib/app/app_shell.dart` | رسم توضيحي فقط؛ ليس بوصلة فعلية ولا نقل كامل |
| الجدول الشهري | `MonthlyScheduleScreen.kt` + `PrayerData.kt` | `Month` في `lib/app/app_shell.dart` + الجدول المحلي | عرض أولي؛ يلزم مطابقة الأعمدة/التنسيق/التاريخ والتدقيق في جميع قيم المصدر |
| الإعدادات والموقع والتصحيح | `SettingsScreen.kt` + `LocationSettingsSection.kt` + `LocationAdjuster.kt` | `Settings` في `lib/app/app_shell.dart` | واجهة أولية؛ وظائف الموقع والحساب والصوت والسطوع والتخزين ليست منقولة بالكامل |
| الأذان والمنبهات والخدمات | `PrayerService.kt` + `PrayerAlarmReceiver.kt` + `PrayerRescheduleWorker.kt` | لا يوجد مقابل مكتمل حاليًا | غير منقول؛ يتطلب تكامل Android أصلي واختبارات نظام |
| الإذن/الدخول والحساب المشترك | `PermissionScreen.kt` + `GoogleAuthManager.kt` + `UserRegistry.kt` | لا يوجد مقابل مكتمل حاليًا | غير منقول؛ لا تُنسخ مفاتيح/ملفات إعدادات حساسة إلى Flutter أو Git دون تدقيق |

## سير العمل المعتمد
1. حماية نسخة العمل وتحديد الفرع والـcommit الذي يجري عليه النقل.
2. قراءة شاشة Kotlin الأصلية وبياناتها وألوانها وسلوكها؛ عدم إعادة التصميم من التخمين.
3. تنفيذ شاشة Flutter ومكوناتها ووظائفها، مع فصل البيانات والمنطق عن العرض قدر الإمكان.
4. إضافة اختبارات البيانات والمنطق، وتشغيل `flutter analyze` و`flutter test` ثم APK workflow.
5. مقارنة لقطة الأصل ولقطة Flutter بالحجم/الكثافة نفسها، تسجيل الفروقات وإصلاحها على دفعات.
6. عدم وضع «مطابق 100%» أو «مكتمل» قبل اختبار بصري وسلوكي موثق.

## ملاحظات بناء
آخر workflow متاح قبل هذا التدقيق فشل بسبب أخطاء Dart syntax/nesting في `app_shell.dart` و`azkar_screen.dart`.
تمت إزالة تعريف `_search` المكرر في commit لاحق، ثم نجح APK workflow على الفرع `ui-azkar-fidelity` في run [51788805910](https://github.com/shahen07811431943-alt/PrayerTimes-IQ/actions/runs/51788805910).
نجاح بناء APK لا يثبت اكتمال الواجهات أو دقة المواقيت أو عمل المنبهات/البوصلة.
