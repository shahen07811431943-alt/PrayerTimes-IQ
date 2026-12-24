# الأذان والمنبهات وقيود المنصات

## User controls
إعداد مستقل لكل صلاة: on/off، تنبيه مسبق، full/short adhan أو tone/vibration/silent notification، صوت، preview، snooze إن أمكن. اعرض حالة permissions/schedule/last refresh/failure/fallback. unique ID لمنع التكرار. ألغِ وجدول من جديد عند location/timezone/date/method/offset/profile changes. لا GPS دائم.

## Android
Notification channels، notifications permission، exact alarms عند الحاجة ووفق إصدار/سياسة، AlarmManager مقابل WorkManager حسب التوقيت، Doze، battery optimization، OEM restrictions، reboot، date/time/timezone changes، app update/revoked permissions. لا تطلب battery exemption بلا سبب. اختبر أجهزة فعلية متعددة، لا تضمن جميع المصنعين.

## iOS
Local notifications عبر API الرسمي، authorization، حدود عدد/نوع/طول الأصوات، background execution، Focus/Silent/notification settings. لا تدّع تشغيل أذان طويل تلقائيًا أو تجاوز إعدادات النظام. اختبار iPhone حقيقي وTestFlight؛ simulator لا يكفي.

## Audio/content rights
ملفات صوت مرخصة أو يملكها المشروع، attribution/license metadata، معاينة واختيار ضمن OS constraints.

## Acceptance tests
كل صلاة schedule، pre-alert، cancel/reschedule عند تغير الإعداد، duplicate prevention، offline، reboot، timezone/DST/date، permission denied/revoked؛ Android Doze/OEM، iOS Focus/Silent/authorization/sound behavior؛ UI يوضح limitations.
