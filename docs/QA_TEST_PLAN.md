# QA test plan

Unit: strict HH:mm parsing, Arabic display round-trip, calculation reference vectors, methods/madhhab/high-latitude/offset policies, leap dates/timezone/DST, dataset integrity, SQLite migrations, Qibla math, calendar policy, zakat validation.

Widget: Arabic RTL, navigation, loading/error/offline/permission/empty states, large fonts, contrast, semantics, tap targets and screen readers.

Integration/device: fresh install, manual/GPS location and denial, offline launch, alarm rescheduling, reboot/Doze/exact-alarm permission/OEM limitations, audio/focus/silent behavior, DB upgrade/export/delete.

Release gates: source and rights audit, tests passing, signed build, physical Android QA. CI is not a substitute for content review or device QA.
