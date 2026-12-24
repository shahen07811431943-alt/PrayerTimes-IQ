# سجل القرارات

## Accepted / fixed scope
- الاسم: PrayerTimes-IQ.
- المنتج: تطبيق إسلامي شامل للصلاة/الأذان/القرآن/الأذكار/القبلة/التقويم/المواسم/الأدوات.
- Android وiOS مطلوبان.
- العربية أولًا وRTL كامل.
- Offline-first للوظائف الأساسية.
- المستودع مصدر الحقيقة الدائم لأي جلسة.
- Flutter/Dart اقتراح أولي مع Native Kotlin/Swift عند الحاجة، يحتاج تأكيد prototype قبل تثبيت كل التفاصيل.
- بيانات رصد سنة: ذكر المستخدم امتلاكها؛ لم تُستلم ولم تُفحص ولم تُعاير.
- OS constraints: لا ضمان للأذان الكامل التلقائي بكل ظروف Android/iOS.

## Open — لا تخمّن
1. المدينة/الموقع الأول أو نطاق المدن.
2. ملف السنة الرصدية ومصدره وtimezone ودقته وما إذا كان جدول أذان أو رصد.
3. طريقة الحساب الافتراضية والجهة المحلية ومذهب العصر.
4. مصادر القرآن/الترجمة/التفسير/الأذكار وحقوقها.
5. صوت الأذان/التلاوات وترخيصها.
6. نطاق MVP لأول إصدار.
7. هوية التطبيق والاسم الظاهر والألوان والشعار.
8. هل توجد حسابات أو cloud sync؟ الافتراضي لا حساب ولا cloud.
9. سياسة مجانية/monetization؛ لا قرار بعد.

## Log
2026-12-24: تأسيس المستودع والوثائق الشاملة وhandoff. حالة التنفيذ: planning/docs only، لا app code ولا dataset.
2026-12-24: أضيفت ملفات Flutter الأولية (pubspec، lint، main، Material 3 shell عربي RTL، smoke test) وGitHub Actions CI workflow. الـ workflow انطلق لكنه فشل مبكرًا دون خطوات ظاهرة أو logs تشخيصية من واجهة GitHub المتاحة؛ لم تُثبت صحة البناء أو الاختبارات. حالة التنفيذ: foundation in progress، CI failure untriaged.


## 2026-12-24 — local Quraj timetable ingest
- Received PDF titled مواقيت الصلاة لمنطقة قراچ; source hash d3d3fd5508f55ad936f5cdeb6ebb716b307214d948c0cd3929105d6eda96202b.
- Extracted 366 month/day rows and bundled compressed base64+gzip JSON asset with a Dart offline loader.
- Source year, timezone, coordinates, method, authority, and observation/calculation provenance remain unknown. February 29 present.
- Printed clock appears 12-hour; Asr/Maghrib/Isha were interpreted as PM. This is an explicit provisional assumption, not confirmed metadata.
- Dataset may be used as a local timetable/reference candidate; not yet declared calibrated/accurate or suitable as a universal prayer calculation engine.


## 2026-12-24 — معيار تخزين الوقت
- القرار: تخزن أوقات الجدول في domain model كأعداد صحيحة تمثل الدقائق منذ منتصف الليل، النطاق 0..1439. مثال 14:50 = 890.
- عرض `HH:mm` بنظام 24 ساعة هو تحويل presentation لا قيمة التخزين الأساسية. لا تُخزن AM/PM ولا يعتمد التحويل على تخمين عند العرض.
- asset المصدر يبقى كما هو، ولا يجرى أي تعديل رقمي على الجدول ضمن هذا التغيير.
- أضيفت اختبارات على عينة 1 يناير و29 فبراير وحدود formatter. الاختبارات أضيفت للكود لكن لم تُشغّل لغياب Flutter SDK في بيئة الجلسة.


## 2026-12-24 — تصحيح قرار تخزين الوقت (يلغي قرار الدقائق السابق)
- توضيح المستخدم: لا يريد تمثيل الوقت بالدقائق منذ منتصف الليل.
- المعيار المطلوب هو بيانات الجدول نفسها بصيغة 24 ساعة `HH:mm`، مثال `05:50` و`14:50` و`17:06`، دون AM/PM ودون تحويل إلى minute-of-day كصيغة تخزين.
- يجب أن تستخدم واجهة الوقت والمنبهات قيمة 24 ساعة الكاملة؛ هذا يميز 11:00 عن 23:00 ويمنع التباس AM/PM.
- التنفيذ لم يكتمل بعد: Dart model/tests والـcompressed asset ما زالت تحتاج تحويلًا متزامنًا. لا تعلن اكتمال القرار حتى تتغير كلها وتُختبر.
