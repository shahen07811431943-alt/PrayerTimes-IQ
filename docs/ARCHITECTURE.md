# Architecture

Presentation: Flutter widgets, navigation, RTL and accessibility.
Application: use cases, validation, orchestration and schedule policy.
Domain: prayer-time values/calculation and repository contracts; no Flutter or SQLite dependencies.
Data/infrastructure: SQLite migrations, bundled datasets, platform plugins and optional remote integrations.
Platform: Android/iOS notification, exact-alarm, location, compass, audio and lifecycle adapters.

## Time correctness
Canonical format is `HH:mm` 24-hour text, not AM/PM or integer minutes. Schedule using full local date/time and timezone; reschedule after date, location, DST, method or offset changes. Display conversion is presentation-only, with Arabic ص/م and tests for midnight/noon/round-trip. The source PDF's year, timezone, authority and PM interpretation are still unknown; it remains provisional until all rows are audited.

## Privacy and content
No account/cloud sync by default. GPS is optional and requested only for relevant functionality; manual location is supported. Do not send precise location off-device without clear notice and consent. Every Quran, translation, tafsir, adhkar, audio, calendar and mosque dataset needs source, version, license and attribution. SQLite migrations are versioned; user data must be exportable/deletable before release.

## Native limits
Android/iOS notifications and audio are OS-managed. Full automatic adhan cannot be guaranteed in every battery, permission, OEM, focus/silent or lifecycle state. Show scheduling state and limitations.
