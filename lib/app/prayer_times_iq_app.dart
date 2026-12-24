import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
        cardTheme: const CardTheme(
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
      ),
      home: const ProjectFoundationScreen(),
    );
  }
}

class ProjectFoundationScreen extends StatelessWidget {
  const ProjectFoundationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PrayerTimes-IQ'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'رفيقك الإسلامي اليومي',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text(
            'بدأ تأسيس التطبيق. ستُعرض مواقيت الصلاة بعد اعتماد محرك الحساب '
            'ومصدر البيانات والإعدادات المحلية.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 20),
          _FoundationStatusCard(),
          SizedBox(height: 16),
          Text(
            'المزايا ضمن خطة المشروع',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          _PlannedFeatureTile(title: 'مواقيت الصلاة والأذان والمنبهات'),
          _PlannedFeatureTile(title: 'القرآن الكريم والقراءة والتلاوة'),
          _PlannedFeatureTile(title: 'الأذكار والأدعية الموثقة'),
          _PlannedFeatureTile(title: 'القبلة والتقويم الهجري والميلادي'),
          _PlannedFeatureTile(title: 'رمضان والصيام والحج والعمرة'),
          _PlannedFeatureTile(title: 'المساجد والسفر والأدوات الإسلامية'),
        ],
      ),
    );
  }
}

class _FoundationStatusCard extends StatelessWidget {
  const _FoundationStatusCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.construction_outlined),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'النسخة الحالية هي أساس التطبيق فقط؛ لم تُنفذ بعد '
                'المواقيت أو المنبهات أو المحتوى الديني.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlannedFeatureTile extends StatelessWidget {
  const _PlannedFeatureTile({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.radio_button_unchecked),
      title: Text(title),
      subtitle: const Text('ضمن خارطة الطريق — لم تُنفذ بعد'),
    );
  }
}
