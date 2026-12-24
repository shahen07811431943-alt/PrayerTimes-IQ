import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../data/local_prayer_timetable.dart';
import '../data/prayer_time_format.dart';

class PrayerTimesIqApp extends StatelessWidget {
  const PrayerTimesIqApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'مواقيت الصلاة', debugShowCheckedModeBanner: false,
    locale: const Locale('ar'), supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: const [GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF145B48)), scaffoldBackgroundColor: const Color(0xFFF4F6F2)),
    home: const PrayerHomeScreen(),
  );
}
class PrayerHomeScreen extends StatefulWidget {
  const PrayerHomeScreen({super.key});
  @override
  State<PrayerHomeScreen> createState() => _PrayerHomeScreenState();
}
class _PrayerHomeScreenState extends State<PrayerHomeScreen> {
  late final Future<LocalPrayerTimetable> _timetable = LocalPrayerTimetable.load();
  static const names = ['الفجر', 'الشروق', 'الظهر', 'العصر', 'المغرب', 'العشاء'];
  static const icons = [Icons.nightlight_round, Icons.wb_twilight, Icons.wb_sunny_outlined, Icons.sunny, Icons.wb_twilight, Icons.nights_stay_outlined];
  DateTime parseTime(String value, DateTime now) {
    final p = value.split(':');
    return DateTime(now.year, now.month, now.day, int.parse(p[0]), int.parse(p[1]));
  }
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final date = now.day.toString() + ' / ' + now.month.toString() + ' / ' + now.year.toString();
    return Scaffold(body: SafeArea(child: FutureBuilder<LocalPrayerTimetable>(
      future: _timetable,
      builder: (context, snapshot) {
        if (snapshot.hasError) return const Center(child: Text('تعذر تحميل مواقيت الصلاة. يرجى المحاولة لاحقًا.'));
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final row = snapshot.data!.forMonthDay(now.month, now.day);
        if (row == null) return const Center(child: Text('لا توجد مواقيت مسجلة لهذا اليوم.'));
        final times = [row.fajr, row.sunrise, row.dhuhr, row.asr, row.maghrib, row.isha];
        final next = times.indexWhere((t) => parseTime(t, now).isAfter(now));
        final nextIndex = next < 0 ? 0 : next;
        return ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 28), children: [
          Row(children: [
            Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFF145B48), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.mosque_rounded, color: Colors.white, size: 26)),
            const SizedBox(width: 12),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('مواقيت الصلاة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              SizedBox(height: 2), Text('قراچ • العراق', style: TextStyle(fontSize: 13, color: Color(0xFF68766F))),
            ])),
            const Icon(Icons.calendar_month_outlined, color: Color(0xFF52645A)),
          ]),
          const SizedBox(height: 24),
          Container(padding: const EdgeInsets.all(23), decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF145B48), Color(0xFF23765D)], begin: Alignment.topRight, end: Alignment.bottomLeft),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [BoxShadow(color: const Color(0xFF145B48).withValues(alpha: .16), blurRadius: 20, offset: const Offset(0, 8))],
          ), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(date, style: const TextStyle(color: Color(0xFFD7E9DF), fontSize: 14)),
            const SizedBox(height: 17), const Text('الصلاة القادمة', style: TextStyle(color: Color(0xFFD7E9DF), fontSize: 15)),
            const SizedBox(height: 4),
            Row(children: [
              Expanded(child: Text(names[nextIndex], style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold))),
              Text(PrayerTimeFormat.to12HourArabic(times[nextIndex]), textDirection: TextDirection.ltr, style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 12), const Divider(color: Color(0x557FFFFFFF)),
            const Row(children: [Icon(Icons.location_on_outlined, color: Color(0xFFD7E9DF), size: 17), SizedBox(width: 5), Text('جدول المواقيت المحلي', style: TextStyle(color: Color(0xFFD7E9DF), fontSize: 12))]),
          ])),
          const SizedBox(height: 27),
          const Row(children: [Text('مواقيت اليوم', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: Color(0xFF172A23))), Spacer(), Text('ص / م', style: TextStyle(fontSize: 12, color: Color(0xFF68766F)))]),
          const SizedBox(height: 13),
          Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0xFFE5EBE6))), child: Column(children: [
            for (var i = 0; i < times.length; i++) ...[
              if (i > 0) const Divider(height: 1, indent: 18, endIndent: 18, color: Color(0xFFEFF2EF)),
              ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 3),
                leading: Container(width: 42, height: 42, decoration: BoxDecoration(color: i == nextIndex ? const Color(0xFFE0F1E7) : const Color(0xFFF2F5F2), borderRadius: BorderRadius.circular(14)), child: Icon(icons[i], color: const Color(0xFF23634E), size: 22)),
                title: Text(names[i], style: TextStyle(fontWeight: i == nextIndex ? FontWeight.w800 : FontWeight.w600, color: const Color(0xFF26362E))),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (i == nextIndex) Container(margin: const EdgeInsetsDirectional.only(end: 9), padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFE0F1E7), borderRadius: BorderRadius.circular(20)), child: const Text('القادمة', style: TextStyle(fontSize: 10, color: Color(0xFF145B48), fontWeight: FontWeight.bold))),
                  Text(PrayerTimeFormat.to12HourArabic(times[i]), textDirection: TextDirection.ltr, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Color(0xFF34483D))),
                ]),
              ),
            ],
          ])),
          const SizedBox(height: 22),
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFEAF0EA), borderRadius: BorderRadius.circular(18)), child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline, color: Color(0xFF527060), size: 20), SizedBox(width: 10),
            Expanded(child: Text('المواقيت معتمدة على الجدول المحلي المحمّل داخل التطبيق.', style: TextStyle(fontSize: 13, height: 1.6, color: Color(0xFF52645A)))),
          ])),
        ]);
      },
    )));
  }
}
