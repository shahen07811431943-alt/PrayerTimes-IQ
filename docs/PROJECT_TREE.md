# PrayerTimes-IQ — Project tree and implementation map

This is the complete target architecture for the Flutter app. Items marked planned are not falsely represented as implemented; actual feature completion is tracked in ROADMAP.

```
PrayerTimes-IQ/
├── .github/workflows/ flutter-ci.yml, android-apk.yml
├── android/                         # Flutter Android host scaffold
├── assets/
│   ├── data/{prayer_timetable,quran,adhkar,calendar}/
│   ├── fonts/                       # licensed Arabic fonts
│   ├── icons/
│   ├── images/
│   └── audio/                       # licensed adhan/recitation
├── docs/
│   ├── PROJECT_TREE.md
│   ├── MASTER_SPEC.md
│   ├── ARCHITECTURE.md
│   ├── ROADMAP.md
│   ├── DECISIONS.md
│   ├── AGENT_HANDOFF.md
│   ├── DATASET_MANIFEST.md
│   ├── PRIVACY.md
│   ├── SOURCES_AND_LICENSES.md
│   ├── QA_TEST_PLAN.md
│   └── release/{ANDROID_BUILD.md,STORE_CHECKLIST.md}
├── lib/
│   ├── main.dart
│   ├── app/{prayer_times_iq_app.dart,app_router.dart,app_theme.dart,app_shell.dart}
│   ├── core/{config,errors,localization,platform,permissions,services,utils,widgets}/
│   ├── domain/{entities,repositories,use_cases}/
│   ├── data/
│   │   ├── app_database.dart
│   │   ├── local_prayer_timetable.dart
│   │   ├── prayer_time_format.dart
│   │   ├── datasources/{local,remote,platform}/
│   │   ├── models/
│   │   ├── repositories/
│   │   └── migrations/
│   ├── features/
│   │   ├── dashboard/
│   │   ├── prayer_times/{domain,data,presentation}/
│   │   ├── calculation_settings/
│   │   ├── locations/
│   │   ├── alarms/
│   │   ├── quran/
│   │   ├── adhkar/
│   │   ├── qibla/
│   │   ├── hijri_calendar/
│   │   ├── ramadan/
│   │   ├── fasting/
│   │   ├── hajj_umrah/
│   │   ├── masajid/
│   │   ├── islamic_tools/{tasbih,zakat,widgets}/
│   │   ├── search/
│   │   ├── bookmarks/
│   │   ├── downloads/
│   │   ├── settings/
│   │   ├── privacy/
│   │   └── onboarding/
│   └── generated/
├── test/{core,data,domain,features,integration,golden}/
├── integration_test/{app_smoke_test.dart,offline_flow_test.dart,prayer_alarm_flow_test.dart}
├── tool/{validate_prayer_dataset.dart,audit_source_pdf.py,release_checks.sh}
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
├── CHANGELOG.md
├── LICENSE
└── .gitignore
```

## Feature map
Dashboard, prayer time calculation and local tables, calculation profiles, saved locations/travel, per-prayer adhan/alarm, Quran and reading state, sourced adhkar, Qibla/compass, Hijri calendar, Ramadan/fasting, Hajj/Umrah guide, mosque directory, tasbih/zakat and other tools, search/bookmarks/downloads, onboarding/settings/privacy, Arabic RTL and English localization, offline-first data and accessibility.

## Rules
- Canonical prayer time data and DB: strict `HH:mm` 24-hour text. UI shows Arabic 12-hour with explicit ص/م only.
- Pure calculation logic belongs in domain and requires reference/regression tests.
- Native alarms/location/sensors/audio stay behind platform adapters; OS behavior and limits must be explained.
- Every religious dataset/audio/font needs origin, edition, license/permission, attribution and checksum before shipping.
- This architecture is not a claim every listed feature is implemented. Only code + tests + verification in ROADMAP counts as done.
