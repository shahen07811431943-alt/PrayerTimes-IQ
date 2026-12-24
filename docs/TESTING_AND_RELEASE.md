# الاختبارات والإطلاق

## Testing
- Unit: prayer engine/date-time/timezone/next prayer/offsets/qibla/content validation/schema.
- Property/regression: event order, DST, leap years, high latitude, methods, engine updates.
- Integration: DB migrations/repositories/alarm reconciliation/location permissions/content offline.
- UI: RTL/navigation/settings/permissions/offline/errors/accessibility.
- Manual: Android devices, iPhone, audio/notifications, compass sensors, battery limits.

## Prayer data
Fixtures موثقة، compare observations بعد الاستلام، holdout temporal split، metrics per prayer/season، لا regressions غير مفسرة ولا training-only accuracy.

## Alarm tests
Per prayer enable/disable/pre-alert/sound/vibration/silent، reschedule on profile/location/time changes، duplicates، reboot/update/permissions/offline، Android Doze/OEM/exact alarms، iOS authorization/Focus/Silent/audio restrictions.

## Content & privacy
Quran integrity/source, indexing/search/RTL, tafsir/translation/adhkar source and license, audio rights, offline downloads/checksums. Test export/delete, permissions, privacy policy, no secrets/log leakage.

## Release checklist
- [ ] versions app/engine/DB/content/calibration
- [ ] Android build/sign/AAB/Play internal test
- [ ] iOS device build/sign/TestFlight/App Store metadata
- [ ] privacy policy/data disclosures
- [ ] source/license attribution inventory
- [ ] Arabic screenshots/help/release notes
- [ ] offline, alarms, timezone/date, permissions smoke test
- [ ] performance/accessibility/known limitations
- [ ] rollback/support plan

لا إطلاق إذا المحرك غير مختبر، أو وعود الأذان غير واقعية، أو محتوى غير موثق/مرخص، أو RTL/offline/privacy غير مكتمل، أو توجد مشاكل حرجة.
