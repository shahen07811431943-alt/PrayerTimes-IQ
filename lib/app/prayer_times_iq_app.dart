import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../data/local_prayer_timetable.dart';
import '../data/prayer_time_format.dart';

class PrayerTimesIqApp extends StatelessWidget {
  const PrayerTimesIqApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF176B55);
    return MaterialApp(
      title: 'PrayerTimes-IQ',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: const PrayerHomeScreen(),
    );
  }
}

class PrayerHomeScreen extends StatefulWidget {
  const PrayerHomeScreen({super.key});

  @override
  State<PrayerHomeScreen> createState() => _PrayerHomeScreenState();
}

class _PrayerHomeScreenState extends State<PrayerHomeScreen> {
  late final Future<LocalPrayerTimetable> _timetable = LocalPrayerTimetable.load();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مواقيت الصلاة — PrayerTimes-IQ')),
      body: FutureBuilder<LocalPrayerTimetable>(
        future: _timetable,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('تعذر تحميل جدول المواقيت المحلي.\n${snapshot.error}'),
            ));
          }
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final now = DateTime.now();
          final row = snapshot.data!.forMonthDay(now.month, now.day);
          if (row == null) return const Center(child: Text('لا توجد بيانات لهذا اليوم في الجدول.'));
          final prayers = [
            ('الفجر', row.fajr), ('الشروق', row.sunrise), ('الظهر', row.dhuhr),
            ('العصر', row.asr), ('المغرب', row.maghrib), ('العشاء', row.isha),
          ];
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text('مواقيت الصلاة اليومية', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text('جدول قراچ المحلي • ${now.day}/${now.month}', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 18),
              Card(child: Column(children: [
                for (final prayer in prayers)
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: Text(prayer.$1, style: const TextStyle(fontWeight: FontWeight.w600)),
                    trailing: Text(PrayerTimeFormat.to12HourArabic(prayer.$2),
                      textDirection: TextDirection.ltr,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
              ])),
              const SizedBox(height: 12),
              const Card(child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('النموذج الداخلي يعرض أوقاتًا بصيغة 24 ساعة HH:mm، وهذه الشاشة تحولها للعرض بصيغة 12 ساعة مع ص/م.\nالجدول مرجعي محلي مستخرج من PDF، ولم تُثبت دقته المستقلة بعد.'),
              )),
              const SizedBox(height: 16),
              const Text('الميزات التالية ستُنفذ حسب خارطة الطريق', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const ListTile(leading: Icon(Icons.notifications_none), title: Text('تنبيهات الصلاة والأذان'), subtitle: Text('قيد التطوير — قيود Android وiOS ستُوضح')),
              const ListTile(leading: Icon(Icons.menu_book_outlined), title: Text('القرآن الكريم والأذكار'), subtitle: Text('قيد التطوير مع توثيق المصادر والحقوق')),
            ],
          );
        },
      ),
    );
  }
}
