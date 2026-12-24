# المواصفات الرئيسية الكاملة — PrayerTimes-IQ

## الرؤية
تطبيق إسلامي موثوق وشامل، عربي أولًا، يعمل Android وiOS، Offline-first، ويجمع المواقيت والأذان والقرآن والأذكار والقبلة والتقويم والمواسم والأدوات.

## الشاشة الرئيسية
الموقع المختار/الحالي وحالة الإذن، التاريخ الميلادي والهجري ومصدره، الصلاة القادمة والوقت والعد التنازلي، جدول الفجر والشروق والظهر والعصر والمغرب والعشاء، حالة المنبه لكل صلاة، طريقة الحساب وأي تصحيح، حالة offline وآخر تحديث.

## مواقيت الصلاة
- حساب الفجر والشروق والظهر والعصر والمغرب والعشاء.
- طرق حساب متعددة، زوايا/دقائق الفجر والعشاء، إعداد العصر Standard/Hanafi، high latitude rules، offsets لكل صلاة، timezone وDST، leap days، عبور اليوم، موقع يدوي/GPS، ارتفاع عند دعم موثوق.
- عرض مصدر الوقت: حساب فلكي/جدول موثوق/تصحيح يدوي، method/profile/engine version، وعدم تغيير الناتج بصمت.
- نتائج موحدة بين المنصتين واختبارات reference/regression/property.
- اختلاف الجداول قد يعود لسياسة محلية أو احتياط أو مصدر مختلف، لا يُعلن خطأ بلا تحليل.

## بيانات سنة الرصد
المستخدم ذكر وجود بيانات رصد لمدة سنة، لكنها لم تصل بعد. عند الاستلام: وثّق الفترة والموقع/timezone ومصدرها وهل هي أوقات أذان أو حساب أو رصد، الأعمدة والدقة والحقوق؛ احتفظ بالأصل خارج Git، أنشئ نسخة sanitized وسجل تنظيف؛ تحقق من missing/duplicates/outliers/order/DST؛ قارن حسب الصلاة والموسم؛ استخدم holdout زمني مستقل؛ احسب MAE/RMSE/median/max/signed bias؛ لا overfit ولا تعمم calibration من مدينة واحدة؛ وثق scope والنسخة والمصدر.

## الأذان والمنبهات
إعداد منفصل لكل صلاة، تفعيل/إيقاف، تنبيه مسبق، أذان كامل/مختصر أو نغمة/اهتزاز/إشعار صامت، صوت اختياري، معاينة، snooze إذا أمكن، منع التكرار، إعادة الجدولة عند تغير اليوم أو الموقع أو timezone أو method/offset.
Android: notifications/channels/exact alarm حسب الإصدار، Doze، battery restrictions، reboot، OEM، permissions. iOS: local notifications، حدود الصوت والجدولة/background، Focus/Silent، authorization. لا ضمان لتشغيل الأذان الكامل في كل حالة؛ اعرض الحالة والقيود واختبر أجهزة فعلية.

## القرآن
نص مضبوط من مصدر موثوق، سور/آيات/أجزاء/أحزاب/صفحات وفق edition، RTL وخط قابل للتكبير، حفظ آخر قراءة/bookmarks، بحث محلي مع normalization لا يغير النص، ترجمة/تفسير بمصدر وحقوق، تلاوة مرخصة وتنزيل offline وتكرار عند توفرها، ورد/ختمة اختياري. لا تعديل للنص دون مراجعة.

## الأذكار والأدعية
الصباح/المساء، بعد الصلاة، النوم، المسجد، الوضوء، السفر وغيرها؛ نص وعدد ومصدر/تخريج وشرح موثق، عداد ومفضلة وتقدم اختياري، تنبيهات وصوت مرخص، offline. لا تعرض غير الموثق على أنه مأثور.

## القبلة
bearing من موقع GPS أو يدوي، بوصلة sensors، تمييز true/magnetic north عند الحاجة، معايرة وتنبيه جودة sensor، fallback عند غيابه، حساب offline.

## التقويم
هجري وميلادي، مناسبات وأيام البيض/الجمعة ورمضان/العيد؛ مصدر وطريقة التقويم موثقة، تعديل يدوي أو اعتماد جهة/رؤية محلية مع سجل، لا تدّع أن الحساب إعلان رسمي للهلال.

## رمضان والصيام
مواقيت الفجر/الإفطار، تنبيه السحور والإفطار، بيان معنى الإمساك ومصدره، أدعية موسمية، ورد/ختمة، تقويم صيام الاثنين والخميس وأيام البيض، خيارات وتذكيرات.

## حج وعمرة
دليل مناسك وخطوات وقوائم وأدعية بمصادر موثقة، offline، والتنبيه أنه لا يغني عن المرشد أو التعليمات الرسمية، تجنب الفتوى غير المرجعية.

## الموقع والسفر
GPS بإذن، اختيار يدوي ومدن/أماكن محفوظة، تحديث مواقيت والمنبهات عند تبديل الموقع/timezone، offline بالموقع المحفوظ، لا إرسال الموقع لخدمة خارجية دون بيان وموافقة.

## المساجد
بحث/خريطة/مفضلة وجدول محلي عند توفر مصدر، تمييز الرسمي عن crowdsourced، لا بيانات أو مواقيت مساجد وهمية أو غير مؤكدة.

## الأدوات
مسبحة رقمية، حاسبة زكاة بمدخلات ونصاب/مصادر واضحة وتنبيه أنها ليست فتوى، Widgets، shortcuts، بحث، مشاركة، PDF/CSV، وضع مسجد، تخصيص وخلفيات، إحصاءات عبادة اختيارية محلية دون لغة لوم.

## UX وAccessibility
RTL حقيقي، Material 3 Android ومراعاة iOS، responsive، dark/light، خط قابل للتكبير، contrast، VoiceOver/TalkBack، touch targets، one-hand، حالات loading/error/offline/permission/sensor، onboarding يطلب الإذن وقت الحاجة فقط.

## المعمارية والتقنية
Flutter/Dart مشتركة، Kotlin/Swift للتكامل Native، طبقات Presentation/Application/Domain/Infrastructure، engine pure/testable، repositories، SQLite ومigrations، Offline-first، بيانات المحتوى versioned. قرارات state management/routing/db/library تسجل في DECISIONS.

## قاعدة البيانات المقترحة
Locations, CalculationProfiles, PrayerTimesCache, AlarmPreferences, AlarmSchedules, ObservationRecords, CalibrationProfiles, QuranBookmarks, ReadingState, AdhkarFavorites, AdhkarProgress, HijriOverrides, NotificationPreferences, AppContentMetadata, SavedPlaces, Downloads, PersonalActivityLog (اختياري محلي).
تتضمن schemas: IDs، source/provenance، version، timestamps، unique keys، migrations، export/delete. cache قابل لإعادة التوليد؛ الأصل الخام منفصل.

## الخصوصية والأمان
الوظائف الأساسية محلية، الموقع اختياري، لا حساب ولا cloud افتراضيًا، أقل صلاحيات، data export/delete، لا analytics دون قرار، لا secrets في Git/logs، مراجعة dependencies وسياسة خصوصية قبل النشر.

## المصادر والحقوق
مصدر/نسخة/ترخيص/attribution/checksum لكل القرآن والتفسير والترجمة والأذكار والصوت والتقويم والجداول والمساجد. لا توزيع لمحتوى غير مرخص.

## الأداء والجودة
startup سريع، countdown منخفض الطاقة، GPS غير مستمر، DB indexed، تنزيلات تحت إدارة المستخدم، errors آمنة، migrations، اختبار offline/RTL/permissions/devices.

## Definition of Done
ميزة موثقة المصدر والسلوك والقيود، كود فعلي واختبارات ناجحة، UX/error states، offline/RTL/accessibility، privacy/permissions، تحديث roadmap، ومراجعة على الأجهزة المناسبة. المحرك مقيم على holdout، alarms مختبرة Native، المحتوى مدقق ومرخص، builds قابلة للنشر.


## صيغة الوقت والتخزين والعرض (قرار معتمد)
- تخزن أوقات المواقيت في dataset وقاعدة البيانات وdomain model كسلاسل 24 ساعة HH:mm مباشرة، مثل 05:50 و14:30 و23:00. لا تخزن كـ12 ساعة أو AM/PM أو integer minutes-since-midnight.
- تعرض حقول الوقت للمستخدم بنظام 12 ساعة مع ص/م واضحين. التحويل للعرض والإدخال فقط، ولا يغيّر القيمة canonical المخزنة.
- يلزم validation للساعات 00–23 والدقائق 00–59، واختبارات تحويل ذهاب/إياب تشمل 00:00 و12:00 و12:01 و23:59، وألا تختلط 11 صباحًا و11 مساءً.
- جدولة المنبه تحتاج تاريخًا فعليًا وtimezone وDST مع قيمة 24 ساعة؛ لا تعتمد على نص 12h وحده.
- أي جدول مصدر يجب تدقيق كل قيمه مقابل الأصل وتوثيق المصدر/السنة/timezone/طريقة الحساب ودرجة الاعتماد قبل وصفه بأنه دقيق أو رسمي.
