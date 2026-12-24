# خارطة الطريق والتنفيذ

الحالة الحالية: **المرحلة 1 قيد التنفيذ: تأسيس Flutter الأولي أُضيف إلى المستودع، لكن بناء التطبيق واختبار الكود لم يثبت نجاحهما.** لا تغير الحالة إلى Done دون كود واختبار/دليل.

## المرحلة 0: مواصفات وبيانات
- [x] كتابة وثائق المشروع وhandoff.
- [ ] استلام بيانات الرصد السنوي، وصفها، فحصها وحفظ الأصل بأمان.
- [ ] تحديد الموقع/المدن الأولى، طريقة الحساب، مذهب العصر، مصدر المقارنة.
- [ ] تحديد مصادر القرآن/الأذكار/التفسير/الصوت والتراخيص.
- [ ] اعتماد MVP وقرارات UI/branding.
**قبول:** القرارات مسجلة، dataset manifest وجودة معروفة، لا ادعاء دقة بلا evidence.

## المرحلة 1: Flutter Foundation
- [ ] scaffold Android/iOS، CI، lint، tests، RTL/localization، theme/accessibility.
- [ ] navigation، onboarding، permissions، local DB/migrations.
**ما أُضيف مبدئيًا في 2026-12-24:** pubspec وDart entry point، Material 3 shell عربي RTL، واجهة تأسيسية توضح أن الميزات غير منفذة، smoke test RTL، وGitHub Actions workflow للتحليل والاختبارات.
**حالة التحقق:** Workflow أُطلق تلقائيًا بعد pushes وسجّل فشلًا مبكرًا؛ بيانات jobs لا تعرض steps وملفات logs لم تُرجع تفاصيل الخطأ. لذلك لا يمكن اعتبار build/analyze/test ناجحًا. لم يُشغّل Flutter محليًا من هذه الجلسة.
**ما لم يُتحقق بعد:** Flutter SDK/build محلي، نجاح pub get/analyze/test، منصتا Android وiOS، قاعدة البيانات، التنقل والإذن والتوطين الكامل.
**قبول:** build المنصتين، شاشة عربية أولية، CI ناجح، offline.

## بيانات مواقيت محلية — تمت إضافتها، بانتظار اعتماد المصدر\n- [x] تحويل جدول PDF المقدم لمنطقة قراچ إلى asset مضغوط offline (366 يومًا، 12 شهرًا، مع 29 فبراير).\n- [x] إنشاء loader/lookup Dart وفحص بنية الصفوف والوقت والتكرار واكتمال أيام الشهور.\n- [x] حفظ manifest: provenance، hashes، تحويل 12h إلى PM، والقيود (السنة/المنطقة الزمنية/الإحداثيات/طريقة الحساب غير محددة).\n- [ ] مراجعة بشرية لكل صفحة PDF وتأكيد معنى قراچ والوقت المسائي، وسنة الجدول وtimezone والمصدر الرسمي.\n- [ ] مقارنة الجدول بمحرك حساب فلكي/مصدر محلي مستقل؛ لا تزال الدقة غير مقاسة.\n**الحالة:** dataset bundled for offline lookup, not yet approved as authoritative schedule or calibration data.\n\n## المرحلة 2: Prayer Engine
- [ ] domain models، calculation methods، timezone/DST/high latitude/Asr/offsets.
- [ ] reference fixtures، مقارنة dataset، holdout، metrics، calibration profile.
**قبول:** tests مرجعية وحدودية، تقرير دقة واضح، no overfit، metadata.

## المرحلة 3: مواقيت ومنبهات
- [ ] home/dashboard، next prayer/countdown/table، location profiles.
- [ ] per-prayer alarms، pre-alert، audio/vibration/silent، schedule reconciliation.
- [ ] Android/iOS native permissions/limits، reboot/date/timezone changes.
**قبول:** اختبار أجهزة حقيقية، منع duplicates، حالة الجدولة واضحة، القيود موثقة.

## المرحلة 4: القبلة والتقويم
- [ ] qibla bearing/compass/calibration/fallback.
- [ ] Hijri/Gregorian، sources/overrides، reminders.
**قبول:** reference tests، sensor/location fallback، مصدر التقويم ظاهر.

## المرحلة 5: القرآن
- [ ] مصدر نص موثوق، navigation/reading/bookmarks/search، tafsir/translation attribution، licensed audio/download، reading plan.
**قبول:** content integrity/rights، RTL، offline، بحث وحفظ.

## المرحلة 6: الأذكار
- [ ] categorized content، sources/takhrij، counter/favorites/progress، reminders/audio، offline.
**قبول:** مراجعة المحتوى والمصدر والحقوق.

## المرحلة 7: رمضان/صيام/حج وعمرة
- [ ] Ramadan calendar/iftar/suhoor، fasting reminders، adhkar/reading plans، Hajj/Umrah guides/checklists.
**قبول:** مواقيت ومصادر محلية، محتوى موثق، توضيح حدود المعلومات.

## المرحلة 8: المساجد/السفر/الأدوات
- [ ] saved locations/travel profiles، mosque source/maps، tasbih، zakat calculator، widgets/export/mosque mode/customization.
**قبول:** data source labels، offline states، privacy/accessibility.

## المرحلة 9: QA والإطلاق
- [ ] unit/integration/UI/accessibility/localization tests.
- [ ] Android Doze/OEM/exact alarms/reboot، iOS permissions/Focus/sound، actual devices.
- [ ] privacy policy، licenses، performance، export/delete، signing/AAB/Play internal testing، TestFlight/App Store.
**قبول:** release checklist، known limitations، smoke test، no critical issues.

## نظام التقدم
لكل ميزة: Planned → In progress → Implemented → Tested → Released. حدّث checkboxes فقط عند evidence. لا تعدّ التصميم أو mockup تنفيذًا. كل commit يذكر ماذا أنجز وما اختبر.


## معيار الوقت الداخلي — 2026-12-24
- [x] نموذج الجدول يحتفظ بكل وقت كعدد صحيح بالدقائق منذ منتصف الليل (00:00)، من 0 إلى 1439.
- [x] صيغة 24 ساعة `HH:mm` متاحة كتنسيق عرض فقط، ولا تخزن كنص أو AM/PM.
- [x] اختبارات تثبت قيم يوم 1 يناير و29 فبراير، وصيغة 00:00/12:13/23:59، ورفض القيم خارج النطاق.
- [ ] تشغيل `flutter analyze` و`flutter test` والتحقق من CI؛ لم يتوفر Flutter محليًا في جلسة التنفيذ، ولا تُعتبر الاختبارات ناجحة حتى تشغيلها فعليًا.
- [ ] مطابقة جميع قيم الـ366 يومًا مع صور PDF الأصلية وتأكيد تفسير صباح/مساء قبل اعتماد الجدول.


## تصحيح معيار الوقت — 2026-12-24
- القرار السابق بتخزين الوقت كدقائق منذ منتصف الليل مرفوض بناءً على توضيح المستخدم، ولا يُعد معيارًا معتمدًا.
- المطلوب: بيانات الجدول ونموذج التطبيق بصيغة 24 ساعة `HH:mm` (مثل `05:50`, `14:50`, `17:06`) مباشرة، دون تحويل/تخزين بالدقائق أو AM/PM.
- يجب تحويل الـasset المضغوط الحالي وجميع حقول النموذج والاختبارات والمنبهات إلى صيغة 24 ساعة متسقة قبل اعتبار المهمة مكتملة. التحويل لم يُنفذ بعد؛ asset الحالي ما زال يحمل أرقامًا compact مستخرجة بصيغة سابقة.
- لا تعتمد على `DateTime` أو توقيت 12 ساعة في مقارنة الجدول أو مطابقة المنبهات؛ يلزم parsing/validation لساعة 00–23 ودقيقة 00–59 مع مقارنة الوقت الكامل.


## معيار الوقت المعتمد — تخزين 24h وعرض 12h
- المطلوب في dataset/DB/domain model: HH:mm بصيغة 24 ساعة مباشرة، وليس minute-of-day أو 12 ساعة.
- المطلوب في حقول واجهة المستخدم: 12 ساعة مع ص/م، والتحويل presentation-only مع round-trip صحيح.
- أمثلة: تخزين 00:15 وعرض 12:15 ص؛ تخزين 14:30 وعرض 02:30 م؛ تخزين 23:00 وعرض 11:00 م.
- [ ] تحويل asset الحالي الذي ما زال compact minute integers إلى سجلات/حقول HH:mm، أو توثيق schema بديل مكافئ يخزن 24h نصيًا.
- [ ] تحويل Dart model والـrepository/database إلى HH:mm مع validation 00..23 و00..59.
- [ ] بناء formatter/parser واجهة 12h ص/م واختبارات round-trip (00:00، 12:00، 12:01، 23:59) وinvalid inputs.
- [ ] التأكد أن المنبهات تستخدم 24h + التاريخ والمنطقة الزمنية، ولا تخزن/تقارن 12h غير مميزة.
- [ ] مراجعة جميع 366 يومًا مقابل PDF الأصلي والتأكد من AM/PM والقيم حرفيًا، مع تقرير اختلافات/تأكيدات.
- [ ] تشغيل Flutter analyze/test وCI بعد التغيير؛ لا تسجل النجاح قبل ظهور نتيجة ناجحة.
- الحالة الحالية: القرار موثق فقط. Asset/model الحاليان ما زالا يستخدمان أعداد minute-of-day؛ UI ليس بعد 12h AM/PM، ولم تجرِ مراجعة بصرية كاملة لكل PDF. لا تدّع التنفيذ أو دقة dataset.


## تنفيذ أولي — نموذج 24h وشاشة المواقيت (قيد التحقق)
- [x] تحديث Dart timetable entry ليحمل قيم الوقت كـStrings بصيغة 24-hour HH:mm، مع دعم قراءة الـlegacy compact rows وتحويلها فورًا إلى strings عند تحميلها.
- [x] إضافة parser/validator مستقل لصيغة HH:mm وتحويل عرض عربي 12h مع ص/م، وإرجاع إدخال 12h إلى canonical 24h.
- [x] إضافة اختبارات للقيم 00:00/12:00/12:01/23:59، والتحويل round-trip، ورفض القيم غير القانونية، وصف 24h مباشر.
- [x] استبدال شاشة placeholder بشاشة مواقيت اليوم من الجدول المحلي تعرض 12 ساعة ص/م.
- [ ] تحويل asset المضغوط نفسه إلى rows بصيغة HH:mm (ما زال legacy integer data).
- [ ] تشغيل Flutter analyze/test وCI والتحقق من النتيجة؛ غير مثبت حتى الآن.
- [ ] مطابقة الـ366 سجلًا بصريًا مع PDF وتأكيد AM/PM قبل وصف البيانات بالدقة.
- ملاحظة: model صار 24h string canonical، لكن asset ما زال مضغوطًا بصيغة الأعداد القديمة ويُحوّل loader عند القراءة. هذه خطوة انتقالية وليست التغيير النهائي لقاعدة البيانات/asset.


## SQLite foundation — 2026-12-24 (implemented, not yet verified by CI)
- [x] Add sqflite and sqflite_common_ffi dependencies.
- [x] Add version-1 local schema for saved locations, prayer-time cache, and per-prayer alarm preferences.
- [x] Store all six timetable values as TEXT canonical 24-hour HH:mm; SQL CHECK constraints validate format and hour range.
- [x] Add repository methods to validate and upsert timetable entries and retrieve by location/date/source.
- [x] Add SQLite FFI tests for save/read and invalid time rejection.
- [ ] Run pub get, format, analyze, and tests in GitHub Actions; verify green run before marking tested.
- [ ] Add schema migration path for version 2+ and tests before changing schema.
- [ ] Convert compressed bundled dataset from legacy integer rows to HH:mm JSON records; remove transitional legacy reader after migration.


## مرحلة الواجهات الكاملة — 2026-12-24
- [x] إضافة shell عربي RTL بأربع وجهات تنقل: الرئيسية، الأقسام، الأدوات، الإعدادات.
- [x] تصميم لوحة الرئيسية ومواقيت اليوم والوصول السريع وحالة offline.
- [x] إضافة كتالوج صفحات مستقل لكل من المواقيت، الحساب والموقع، الأذان، القرآن، الأذكار، القبلة، التقويم، رمضان والصيام، الحج والعمرة، المساجد، السفر، المسبحة والزكاة، البحث والمفضلة، والتنزيلات.
- [x] إضافة صفحات تفاصيل تصميمية قابلة للتنقل لكل قسم، وصفحات الأدوات والإعدادات والمظهر والخصوصية.
- [x] تحديث اختبار الواجهة لاختبار RTL والتنقل وفتح صفحة القسم.
- [ ] تشغيل Flutter analyze/test/build والتحقق من نجاح CI بعد هذه التغييرات.
- [ ] المرحلة التالية: توصيل كل صفحة بمصادر البيانات الفعلية والتخزين والمحرك والصلاحيات والخدمات؛ لا تعتبر هذه الشاشات ميزات وظيفية بعد.
