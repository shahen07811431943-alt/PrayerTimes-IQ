# Dataset manifest — local Quraj prayer timetable

## Source and provenance
- Original user-supplied file: `مواقيت_الصلاة.pdf` (12-page PDF; original file preserved in the conversation upload, not committed as a binary source copy).
- SHA-256 of supplied PDF: `d3d3fd5508f55ad936f5cdeb6ebb716b307214d948c0cd3929105d6eda96202b`
- Printed Arabic title: `مواقيت الصلاة لمنطقة قراچ`
- Area label: قراچ / Quraj / Qaraj; English transliteration not independently confirmed.
- App asset: `assets/quraj_prayer_times_366.json.gz.b64`
- Asset SHA-256: `5b5c48824d38617922fd761e08282ed3a21f36562b26ddd95a36c513522af022`
- Extracted table: 366 rows across 12 months, with month lengths 31,29,31,30,31,30,31,31,30,31,30,31.

## Data semantics
- Columns: Fajr, Sunrise, Dhuhr, Asr, Maghrib, Isha.
- Source prints 12-hour clock values without AM/PM. Extraction preserves Fajr/Sunrise/Dhuhr as morning/sunrise/noon and interprets Asr/Maghrib/Isha as PM (adds 12 hours to printed hour). This inferred convention needs local human confirmation.
- Stored values are integer minutes after midnight in compact JSON arrays: `[month,day,fajr,sunrise,dhuhr,asr,maghrib,isha]`.
- Year is not stated in the PDF. The source includes February 29, so the table has a leap-day-shaped 366-day cycle; do not assign a Gregorian year or apply it to non-leap years without an explicit policy.
- Timezone, latitude/longitude, elevation, calculation method, author/publisher, and whether the table is observational, locally calculated, or officially approved are unknown.

## Validation performed during extraction
- Arabic numerals normalized to ASCII digits.
- Source column order (Isha, Maghrib, Asr, Dhuhr, Sunrise, Fajr) mapped to the app model.
- 366 rows extracted; each month has the expected number of rows; days are continuous 1..month length.
- Each of the six fields has a legal 24-hour time after PM interpretation.
- These structural checks do not confirm OCR fidelity, source authority, or astronomical/religious accuracy. Human comparison against all PDF page images and an independent local authority/source is still required before public production use.


## قرار التخزين والعرض — التنفيذ قيد الانتظار
- المعيار المستهدف: أوقات البيانات المخزنة تكون 24-hour HH:mm strings مباشرة. واجهة التطبيق تعرض 12-hour مع ص/م فقط.
- الـasset الحالي ما زال compact integer minute-of-day؛ لذلك لا يمثل بعد schema التخزين النهائي المطلوب، ولا يجوز وصفه بأنه متوافق مع القرار الجديد.
- التحقق الحالي بنيوي (366 صفًا/تواريخ/قيم قانونية) فقط، وليس مراجعة بصرية كاملة لكل صف. يجب إجراء comparison شامل PDF→dataset وإثبات القيم وتأكيد تفسير PM قبل اعتبار الجدول دقيقًا أو معتمدًا.


## حالة التنفيذ البرمجي بعد تحديث النموذج
- Domain model صار يعرّف قيم الوقت كسلاسل HH:mm، والـloader يحول الأعداد compact القديمة إلى strings عند ingestion.
- الـasset المصدر نفسه ما زال يحمل integer minute-of-day arrays؛ لم يجرِ تحويله إلى canonical HH:mm في هذا التغيير.
- لا تزال مراجعة جميع 366 صفًا مقابل PDF، وتأكيد AM/PM، والتحقق المستقل من الدقة/المصدر، غير مكتملة.
