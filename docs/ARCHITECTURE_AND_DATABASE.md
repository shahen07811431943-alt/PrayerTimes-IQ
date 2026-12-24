# المعمارية وقاعدة البيانات

## Principles
Flutter/Dart shared code؛ Kotlin/Swift native adapters عند الحاجة. Offline-first. فصل Presentation/Application/Domain/Infrastructure. محرك الصلاة pure/testable. repositories تعزل storage/network/platform. لا منطق حسابي في widgets.

## Structure proposal
lib/app (routing/theme/localization), core (time/errors/permissions), domain (prayer/qibla/calendar/content), data (database/repositories/sources), features (home/prayer/alarms/qibla/calendar/quran/adhkar/ramadan/hajj/locations/mosques/tools/settings); test; integration_test; assets; android; ios; scripts; docs; CI.
هذا هيكل مستهدف وليس كودًا موجودًا حاليًا.

## Entities
- Locations: id/label/coordinates/timezone/source/selected.
- CalculationProfiles: method/Fajr-Isha params/Asr/high latitude/offsets/engine.
- PrayerTimesCache: location/profile/date/event/local time/UTC/source/version.
- AlarmPreferences: event/enabled/type/sound/vibration/lead/snooze.
- AlarmSchedules: unique key/event instant/OS ID/state/version.
- ObservationRecords: source/date/location/raw ref/event values/precision/validation.
- CalibrationProfiles: scope/params/engine/data manifest/train-test/metrics/approved.
- QuranBookmarks/ReadingState: edition/surah/ayah/page/time.
- AdhkarFavorites/Progress: content ID/count/target/history optional.
- HijriOverrides: date/adjustment/authority/source/effective range.
- NotificationPreferences, AppContentMetadata, SavedPlaces, Downloads, PersonalActivityLog (optional local only).

## DB rules
SQLite via Drift or alternative after ADR; schema version/migrations/transactions/indexes/unique keys. Store instants with timezone context; never plain time without date/location. Cache regenerable, raw observations separate. export/delete. No location history by default.

## Decisions to record
state management, routing, database, astronomy library, notification plugins, Quran/adhkar datasets, font/audio licenses, sync/cloud. Document rationale and tradeoffs in DECISIONS.md.
