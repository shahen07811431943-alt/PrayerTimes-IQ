# محرك مواقيت الصلاة وبيانات الرصد السنوية

## Inputs/Outputs
Inputs: latitude/longitude، مصدر location، التاريخ المحلي، IANA timezone، method، Fajr/Isha angle أو minutes، Asr shadow factor، high latitude rule، offsets، elevation عند دعمها.
Outputs: Fajr, Sunrise, Dhuhr, Asr, Maghrib, Isha مع local time/UTC عند الحاجة، method/parameters، engine version، source/profile، وقت الحساب وحالات عدم الصلاحية.

## Engineering
استخدم مكتبة/algorithm فلكي موثق ومراجع، لا approximation غير مختبرة. الحساب في domain layer لا UI. تعامل مع DST، leap day، timezone changes، عبور منتصف الليل، high latitudes، precision، missing/invalid events. وثق تعريف sunrise/sunset والارتفاع والانكسار. offsets ظاهرة للمستخدم. لا تجعل جدول محلي وحساب فلكي مصدرًا واحدًا بصمت.

## بيانات السنة
لم تُسلّم بعد. قبل المعالجة سجّل: صيغة الملف، السنة/الفترة، الموقع، timezone، المصدر/الجهة، هل هي مواقيت أذان أو جدول أو رصد، الأعمدة، دقة الوقت، أي offsets/احتياط، الحقوق والموافقة.
- الأصل immutable محفوظ بأمان خارج Git.
- dataset manifest: source/period/location/timezone/columns/precision/license/checksum.
- normalize dates/times، validation duplicates/missing/out-of-range/order/DST/outliers.
- audit log لكل تحويل raw→cleaned وسبب التغيير.
- تقرير تغطية وجودة.
- baseline engine comparison.
- holdout زمني مستقل، لا تقييم على training فقط.
- قيّم MAE/RMSE/median absolute/max absolute/signed bias حسب الصلاة والموسم وعدد العينات.
- معايرة محدودة ومبررة، تجنب overfit، لا تعميم على موقع آخر.
- profile يحمل scope/location/source/engine version/dataset version/metrics.
- لا ترفع raw data إلى Git دون موافقة.

## Tests
Reference fixtures بمصدر، methods/Asr/high latitude/timezone/DST/leap day/day rollover، property/regression tests، event ordering، null/NaN handling، independent holdout report.

## Accuracy cautions
قد تختلف الجداول بسبب method أو policy محلية أو احتياط أو تعريف الرصد. لا تدّع 100% أو اعتماد رسمي بلا evidence. أظهر source/method/last update، وبيّن أن calibration للموقع/المصدر فقط عند اللزوم.
