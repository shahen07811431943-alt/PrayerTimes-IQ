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


## 2026-12-24 — صيغة الوقت النهائية (تخزين 24 ساعة، عرض 12 ساعة)
- القرار المعتمد الآن: قاعدة البيانات والـdataset وDomain Model تحفظ الوقت مباشرة كسلسلة HH:mm بنظام 24 ساعة، مثل 05:50, 14:30, 23:00، دون AM/PM ودون تخزين بالدقائق منذ منتصف الليل.
- واجهة المستخدم تعرض وتسمح بإدخال الوقت بنظام 12 ساعة مع مؤشر واضح ص/م (AM/PM)، والتحويل محصور في طبقة presentation ولا يغير القيمة المخزنة.
- أمثلة التحويل: 00:15 ⇄ 12:15 ص، 12:00 ⇄ 12:00 م، 14:30 ⇄ 02:30 م، 23:00 ⇄ 11:00 م. يلزم round-trip tests والتعامل الصحيح مع منتصف الليل والظهر.
- التحقق من التخزين: parsing مضبوط للساعات 00..23 والدقائق 00..59، رفض الوقت غير الصالح، وعدم تحويل البيانات بصمت.
- يجب فحص ومقارنة جميع أوقات الـ366 سجلًا مع PDF الأصلي، لا الاكتفاء بفحص الهيكل أو عينة؛ وتأكيد تفسير الساعات المسائية (إضافة 12) بصريًا/من مصدر محلي. لا توصف البيانات بالدقة أو الاعتماد الرسمي قبل اكتمال هذا التدقيق.
- هذا القرار يلغي قرارات الوقت السابقة التي ذكرت minute-of-day أو عرض 24 ساعة للمستخدم. التنفيذ المتناسق للـasset/model/UI/tests/alarms ما زال مطلوبًا ولا يُعد منجزًا حتى التحقق.


## تنفيذ أولي — 24h domain / 12h presentation
- تم تنفيذ نموذج Dart الذي يحتفظ بقيم الوقت كـHH:mm strings، مع parser/validator strict وتحويل UI عربي 12h ص/م round-trip.
- تم استبدال shell التأسيسي بشاشة مواقيت يومية تقرأ الجدول المحلي وتعرض 12h.
- الـasset لا يزال legacy compressed minute integers والـloader يحولها عند القراءة؛ لم يتغير schema الملف نفسه بعد. التنفيذ غير مكتمل حتى asset/database migration وCI/tests وsource audit.
