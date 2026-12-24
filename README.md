# PrayerTimes-IQ

تطبيق إسلامي شامل لمواقيت الصلاة والأذان والقرآن والأذكار والقبلة والتقويم، عربي أولًا، Offline-first، Android وiOS.

**الحالة:** الوثائق التأسيسية مكتملة، وأضيفت بداية Flutter/Dart (app shell عربي RTL وsmoke test وCI workflow). لم يتم بعد بناء التطبيق أو تشغيل الاختبارات/CI، ولا تزال الميزات الدينية ومحرك الصلاة غير منفذة.

ابدأ بقراءة `AGENT_HANDOFF.md` ثم `docs/MASTER_SPEC.md` و`docs/ROADMAP.md`.

الوثائق التفصيلية تشمل مواصفات المنتج، محرك الصلاة وبيانات السنة الرصدية، الأذان وحدود Android/iOS، المعمارية وقاعدة البيانات، القرارات المفتوحة، الاختبارات والإطلاق.

المستودع مصدر الحقيقة الدائم. لا تدّع تنفيذًا لم يتم، ولا تختلق بيانات أو محتوى دينيًا، ولا ترفع بيانات شخصية أو أسرارًا. Flutter/Dart خيار معماري مبدئي، مع Native Kotlin/Swift عند الحاجة. الوظائف الأساسية Offline، والعربية RTL مطلوبة بالكامل.


## Local Quraj timetable data
A source-attributed 366-row month/day table for the area printed as قراچ is now bundled for offline lookup at `assets/quraj_prayer_times_366.json.gz.b64`. See `assets/DATASET_MANIFEST.md` and `lib/data/local_prayer_timetable.dart`. The source does not identify its Gregorian year, timezone, coordinates, calculation method, or authority. Asr/Maghrib/Isha were provisionally interpreted as PM from the printed 12-hour notation. The table is not yet independently validated and must not be presented as a scientifically calibrated general prayer-time engine.


## Internal time representation
Prayer-time model fields use integer minutes since midnight (00:00–23:59). `HH:mm` in 24-hour format is a display getter only. See `docs/DECISIONS.md` and the roadmap verification status; the PDF-derived table remains pending full source-by-source validation and has not been calibrated or approved as an authoritative engine.


## Time format correction
The user explicitly rejected minute-of-day storage. The required timetable/model representation is 24-hour `HH:mm` directly (e.g. `05:50`, `14:50`, `17:06`), with alarms using full 24-hour time to distinguish 11:00 from 23:00. The current compact dataset and Dart model still need coordinated conversion; see the handoff and decisions log. Do not claim this conversion is complete.


## Time format (accepted requirement)
- Canonical timetable/database/domain values must be 24-hour HH:mm strings (e.g. 05:50, 14:30, 23:00), not minute-of-day integers.
- User-facing time fields should display/input 12-hour time with explicit ص/م. Conversion is presentation-only and must round-trip without changing stored values.
- The currently bundled compact asset and Dart loader still use minute-of-day integers; this requirement is documented but implementation is pending. Do not claim it is completed.
- The 366-row PDF-derived dataset needs full visual comparison against the source and confirmation of evening-hour interpretation before any accuracy/authority claim.


## أول تنفيذ برمجي لمواقيت الصلاة
- شاشة يومية تقرأ جدول قراچ المحلي وتعرض الأوقات 12 ساعة مع ص/م.
- نموذج Dart يحمل القيم canonical كـ24-hour HH:mm strings، ويحتوي validator/formatter وround-trip conversion.
- loader يدعم حاليًا asset القديم المضغوط بالأعداد عبر تحويله إلى HH:mm أثناء التحميل. لم يُحوّل asset نفسه بعد إلى HH:mm.
- الاختبارات مكتوبة لكنها لم تُشغّل بعد بسبب عدم توفر Flutter SDK في بيئة التنفيذ؛ دقة جدول PDF لم تُراجع بصريًا كاملة ولا تزال غير معتمدة.


## SQLite local foundation (in progress)
قاعدة SQLite إصدار 1 أضيفت محليًا، وتحتوي saved locations وcache لمواقيت الصلاة وتفضيلات المنبهات. مواقيت DB محفوظة كنصوص 24-hour HH:mm مع قيود تحقق. توجد اختبارات SQLite عبر FFI، لكنها لم تُشغّل/تُثبت بعد بنتيجة CI ناجحة. الـasset المضغوط ما زال يحتاج التحويل من legacy integer records إلى HH:mm.
