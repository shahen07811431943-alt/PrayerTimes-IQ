import 'package:flutter/material.dart';

// Ported from ScreenDesigns.kt (Jetpack Compose -> Flutter).
// Layout, tab order, labels, colors, values and controls follow the original.
// WARNING: the prayer times, countdown, clock and dates below are the static
// mock values from the original app. They are NOT real prayer times.

class Ui {
  static const cream = Color(0xFFF5EDD8);
  static const dark = Color(0xFF3B2D1A);
  static const sub = Color(0x993B2D1A);
  static const gold = Color(0xFF8A6A2F);
  static const green = Color(0xFF4CAF50);
  static const red = Color(0xFFB11E3A);
}

enum MawaqitiTab { home, azkar, qibla, month, settings }

class MawaqitiUiGallery extends StatefulWidget {
  const MawaqitiUiGallery({super.key});

  @override
  State<MawaqitiUiGallery> createState() => _MawaqitiUiGalleryState();
}

class _MawaqitiUiGalleryState extends State<MawaqitiUiGallery> {
  MawaqitiTab _tab = MawaqitiTab.home;

  Widget _body() {
    switch (_tab) {
      case MawaqitiTab.home:
        return const HomeDesign();
      case MawaqitiTab.azkar:
        return const AzkarDesign();
      case MawaqitiTab.qibla:
        return const QiblaDesign();
      case MawaqitiTab.month:
        return const MonthDesign();
      case MawaqitiTab.settings:
        return const SettingsDesign();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Ui.cream,
      body: SafeArea(bottom: false, child: _body()),
      bottomNavigationBar: Container(
        color: Colors.white.withValues(alpha: .85),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navItem('الرئيسية', Icons.home, MawaqitiTab.home),
                _navItem('الأذكار', Icons.menu_book, MawaqitiTab.azkar),
                _navItem('القبلة', Icons.explore, MawaqitiTab.qibla),
                _navItem('الشهر', Icons.calendar_month, MawaqitiTab.month),
                _navItem('الإعدادات', Icons.settings, MawaqitiTab.settings),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(String label, IconData icon, MawaqitiTab tab) {
    final active = _tab == tab;
    return InkWell(
      onTap: () => setState(() => _tab = tab),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 39,
              height: 39,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? Ui.gold : Colors.transparent,
              ),
              child: Icon(icon, color: active ? Colors.white : Ui.sub),
            ),
            Text(
              label,
              style: TextStyle(color: active ? Ui.gold : Ui.sub, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Home ----------

class HomeDesign extends StatelessWidget {
  const HomeDesign({super.key});

  static const _prayers = [
    ('الفجر', '٠٥:١٢ ص'),
    ('الشروق', '٠٦:٣٧ ص'),
    ('الظهر', '١٢:٠٤ م'),
    ('العصر', '٠٣:١٨ م'),
    ('المغرب', '٠٥:٤٦ م'),
    ('العشاء', '٠٧:٠٥ م'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Column(
        children: [
          const SizedBox(height: 45),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('🌙', style: TextStyle(fontSize: 34)),
              Text('✨', style: TextStyle(fontSize: 26)),
            ],
          ),
          const Text(
            'الخميس، ١١ ديسمبر ٢٠٢٦',
            style: TextStyle(color: Ui.sub, fontSize: 16),
          ),
          const Text(
            '٠٥:٣٠:٤٥ م',
            style: TextStyle(color: Ui.dark, fontSize: 46, fontWeight: FontWeight.bold),
          ),
          const Text(
            'الوقت المتبقي لصلاة المغرب:',
            style: TextStyle(color: Ui.sub, fontSize: 13),
          ),
          const Text(
            '٠١:٢٥:٣٠',
            style: TextStyle(color: Ui.gold, fontSize: 58, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < _prayers.length; i++)
            _prayerRow(_prayers[i].$1, _prayers[i].$2, highlighted: i == 4),
          const SizedBox(height: 18),
        ],
      ),
    );
  }

  Widget _prayerRow(String name, String time, {required bool highlighted}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: highlighted ? Ui.gold : Colors.white.withValues(alpha: .88),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(time, style: const TextStyle(color: Ui.dark, fontSize: 20)),
          Text(
            name,
            style: const TextStyle(color: Ui.dark, fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// ---------- Azkar ----------

const List<(String, String)> kAzkarCategories = [
  ('مقدمة', '📖'),
  ('المفضلة', '⭐'),
  ('جميع الدعاء', '♾'),
  ('الصباح والمساء', '🌤'),
  ('النوم', '🌙'),
  ('الطهارة', '🚿'),
  ('الأذان والمسجد', '🕌'),
  ('الصلاة', '🕐'),
  ('السفر', '✈'),
  ('اللباس', '👕'),
  ('السلام', '🤝'),
  ('الطعام والشراب', '🍽'),
  ('المعاملة', '🏦'),
  ('الزواج', '💍'),
  ('الخوف والكرب', '🫀'),
  ('المرض', '🏥'),
  ('الموت', '⏳'),
  ('الحج والعمرة', '🏡'),
  ('الحالات المختلفة', '🔆'),
  ('الآداب', '🎓'),
  ('القرآن', '📗'),
  ('الجمعة', '📅'),
  ('العيد', '🎊'),
  ('الأحوال الجوية', '☁'),
];

const List<String> kAzkarTexts = [
  'أصبحنا وأصبح الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له.',
  'اللهم بك أصبحنا وبك أمسينا، وبك نحيا وبك نموت وإليك النشور.',
  'سبحان الله وبحمده، سبحان الله العظيم.',
];

class AzkarDesign extends StatefulWidget {
  const AzkarDesign({super.key});

  @override
  State<AzkarDesign> createState() => _AzkarDesignState();
}

class _AzkarDesignState extends State<AzkarDesign> {
  String _category = 'الصباح والمساء';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final texts = kAzkarTexts
        .where((t) => _query.trim().isEmpty || t.contains(_query))
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 18, bottom: 10),
            child: Text(
              'الأذكار والأدعية',
              style: TextStyle(color: Ui.dark, fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'ابحث في الأذكار والأدعية',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text(
              'التصنيفات',
              style: TextStyle(color: Ui.gold, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (var i = 0; i < kAzkarCategories.length; i += 3)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      children: [
                        for (final c in kAzkarCategories.skip(i).take(3))
                          Expanded(child: _categoryTile(c.$1, c.$2)),
                        for (var k = kAzkarCategories.skip(i).take(3).length; k < 3; k++)
                          const Spacer(),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    'أذكار: $_category',
                    style: const TextStyle(
                      color: Ui.dark,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                for (var i = 0; i < texts.length; i++)
                  ZikrCard(index: i + 1, text: texts[i]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryTile(String name, String emoji) {
    final selected = _category == name;
    return Material(
      color: selected ? Ui.gold.withValues(alpha: .16) : Colors.white,
      borderRadius: BorderRadius.circular(13),
      child: InkWell(
        borderRadius: BorderRadius.circular(13),
        onTap: () => setState(() => _category = name),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 24)),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Ui.dark, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ZikrCard extends StatefulWidget {
  const ZikrCard({super.key, required this.index, required this.text});

  final int index;
  final String text;

  @override
  State<ZikrCard> createState() => _ZikrCardState();
}

class _ZikrCardState extends State<ZikrCard> {
  int _count = 0;
  bool _fav = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'الذكر ${widget.index}',
                  style: const TextStyle(color: Ui.gold, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                onPressed: () => setState(() => _fav = !_fav),
                icon: Icon(
                  _fav ? Icons.favorite : Icons.favorite_border,
                  color: Ui.gold,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              widget.text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF1A0800),
                fontSize: 18,
                height: 1.7,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('التكرار: $_count', style: const TextStyle(color: Ui.sub)),
              Row(
                children: [
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: Ui.gold),
                    onPressed: () => setState(() => _count++),
                    child: const Text('تسبيح'),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _count = 0),
                    child: const Text('إعادة'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------- Qibla ----------

class QiblaDesign extends StatelessWidget {
  const QiblaDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 36, 18, 0),
          child: Text(
            'اتجاه القبلة',
            style: TextStyle(color: Ui.dark, fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'وجّه الجهاز حتى يستقر السهم في الأعلى',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Ui.dark, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 280,
                  height: 280,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(size: const Size(280, 280), painter: _QiblaPainter()),
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.explore, color: Ui.gold, size: 72),
                          Text(
                            'الكعبة المشرفة',
                            style: TextStyle(color: Ui.dark, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text('زاوية القبلة: —° من الشمال', style: TextStyle(color: Ui.sub)),
                const Text(
                  'الموقع المستخدم في الحساب مأخوذ من إعدادات الموقع في التطبيق',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Ui.sub, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QiblaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = Ui.gold.withValues(alpha: .4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );
    canvas.drawCircle(
      c,
      r * .78,
      Paint()
        ..color = Ui.gold.withValues(alpha: .18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    final tip = Offset(c.dx, c.dy - r + 24);
    canvas.drawLine(
      c,
      tip,
      Paint()
        ..color = Ui.gold
        ..strokeWidth = 9,
    );
    canvas.drawCircle(tip, 13, Paint()..color = Ui.gold);
    canvas.drawCircle(c, 8, Paint()..color = Ui.dark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------- Month ----------

class MonthDesign extends StatelessWidget {
  const MonthDesign({super.key});

  static const _headers = ['اليوم', 'فجر', 'شروق', 'ظهر', 'عصر', 'مغرب', 'عشاء'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 35, 16, 0),
          child: Text(
            'توقيت الشهر',
            style: TextStyle(color: Ui.dark, fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('ديسمبر ٢٠٢٦', style: TextStyle(color: Ui.gold, fontSize: 13)),
        ),
        const SizedBox(height: 12),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 9),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              for (var i = 0; i < _headers.length; i++)
                Expanded(
                  flex: i == 0 ? 8 : 10,
                  child: Text(
                    _headers[i],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Ui.gold,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemCount: 31,
            itemBuilder: (context, i) {
              final day = i + 1;
              final highlighted = day == 11;
              return Column(
                children: [
                  Container(
                    color: highlighted ? Ui.gold.withValues(alpha: .3) : Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 8,
                          child: Text(
                            '$day',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: highlighted ? Ui.gold : Ui.dark,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        for (var k = 0; k < 6; k++)
                          const Expanded(
                            flex: 10,
                            child: Text(
                              '—:—',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Ui.sub, fontSize: 11),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Divider(color: Ui.dark.withValues(alpha: .08), height: 1),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------- Settings ----------

class SettingsDesign extends StatefulWidget {
  const SettingsDesign({super.key});

  @override
  State<SettingsDesign> createState() => _SettingsDesignState();
}

class _SettingsDesignState extends State<SettingsDesign> {
  double _brightness = .7;

  static const _prayers = [
    ('الفجر', '🌄'),
    ('الظهر', '🌞'),
    ('العصر', '🌇'),
    ('المغرب', '🌆'),
    ('العشاء', '🌙'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'الإعدادات',
          style: TextStyle(color: Ui.dark, fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _card(
          children: [
            const Text(
              'الإعدادات العامة',
              style: TextStyle(color: Ui.gold, fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const Text('سطوع الشاشة', style: TextStyle(color: Ui.dark)),
            Row(
              children: [
                const Text('🌙'),
                Expanded(
                  child: Slider(
                    value: _brightness,
                    onChanged: (v) => setState(() => _brightness = v),
                  ),
                ),
                const Text('☀️'),
              ],
            ),
            const Text(
              'الموقع الجغرافي',
              style: TextStyle(color: Ui.dark, fontWeight: FontWeight.bold),
            ),
            const Text('الموقع الحالي', style: TextStyle(color: Ui.sub, fontSize: 13)),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.location_on),
              label: const Text('إعداد الموقع'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'إعدادات الصلوات',
          style: TextStyle(color: Ui.gold, fontSize: 17, fontWeight: FontWeight.bold),
        ),
        for (final p in _prayers) ...[
          PrayerSettings(name: p.$1, emoji: p.$2),
          const SizedBox(height: 10),
        ],
        const _GeneralAlertSettings(),
        const SizedBox(height: 10),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: Ui.gold,
            minimumSize: const Size.fromHeight(54),
          ),
          onPressed: () {},
          icon: const Icon(Icons.check),
          label: const Text('حفظ الإعدادات'),
        ),
      ],
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _GeneralAlertSettings extends StatefulWidget {
  const _GeneralAlertSettings();

  @override
  State<_GeneralAlertSettings> createState() => _GeneralAlertSettingsState();
}

class _GeneralAlertSettingsState extends State<_GeneralAlertSettings> {
  bool _notifications = true;
  bool _vibration = true;
  bool _silent = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .65),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'إعدادات التنبيه العامة',
            style: TextStyle(color: Ui.gold, fontWeight: FontWeight.bold),
          ),
          switchRow(
            'إشعارات الصلاة',
            'إظهار تنبيه عند دخول وقت الصلاة',
            _notifications,
            (v) => setState(() => _notifications = v),
          ),
          switchRow(
            'الاهتزاز',
            'اهتزاز الجهاز مع التنبيه',
            _vibration,
            (v) => setState(() => _vibration = v),
          ),
          switchRow(
            'الوضع الصامت التلقائي',
            'تفعيل الصامت وفق إعدادات الصلاة',
            _silent,
            (v) => setState(() => _silent = v),
          ),
        ],
      ),
    );
  }
}

class PrayerSettings extends StatefulWidget {
  const PrayerSettings({super.key, required this.name, required this.emoji});

  final String name;
  final String emoji;

  @override
  State<PrayerSettings> createState() => _PrayerSettingsState();
}

class _PrayerSettingsState extends State<PrayerSettings> {
  static const _voices = [
    'حمادي عبد الله',
    'جاسم حمادي',
    'وسام حمادي',
    'عبد الملك جاسم',
    'ريان جاسم',
    'اختر من الهاتف 📁',
  ];

  bool _expanded = false;
  String _voice = _voices.first;
  bool _sound = true;
  bool _vibration = false;
  bool _vibrateOnly = false;
  bool _silent = false;
  bool _firstAdhan = false;
  double _minutesBefore = 30;

  @override
  Widget build(BuildContext context) {
    final isFajr = widget.name == 'الفجر';
    final status = _sound
        ? '🔊 $_voice'
        : (_vibrateOnly ? 'هزاز فقط' : 'صامت');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Text(widget.emoji, style: const TextStyle(fontSize: 26)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(
                            color: Ui.dark,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(status, style: const TextStyle(color: Ui.sub, fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(
                    _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Ui.gold,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Container(
              color: Ui.cream.withValues(alpha: .6),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🎙️ اختيار المؤذن',
                    style: TextStyle(color: Ui.gold, fontWeight: FontWeight.bold),
                  ),
                  for (final v in _voices)
                    InkWell(
                      onTap: () => setState(() => _voice = v),
                      child: Row(
                        children: [
                          Icon(
                            _voice == v
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color: Ui.gold,
                          ),
                          Text(v, style: const TextStyle(color: Ui.dark, fontSize: 14)),
                        ],
                      ),
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: Ui.green),
                          onPressed: () {},
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('معاينة'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(backgroundColor: Ui.red),
                          onPressed: () {},
                          icon: const Icon(Icons.close),
                          label: const Text('إيقاف'),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 20),
                  const Text(
                    '🔔 خيارات التنبيه',
                    style: TextStyle(color: Ui.gold, fontWeight: FontWeight.bold),
                  ),
                  switchRow(
                    'تشغيل الأذان بالصوت',
                    'سيتم تشغيل صوت الأذان',
                    _sound,
                    (v) => setState(() => _sound = v),
                  ),
                  switchRow(
                    'الاهتزاز',
                    'الهاتف سيهتز عند الأذان',
                    _vibration,
                    (v) => setState(() => _vibration = v),
                  ),
                  switchRow(
                    'تنبيه بالهزاز فقط',
                    'بدون صوت — هزاز فقط',
                    _vibrateOnly,
                    (v) => setState(() => _vibrateOnly = v),
                  ),
                  switchRow(
                    'الوضع الصامت التلقائي',
                    'تفعيل الصامت خلال الصلاة',
                    _silent,
                    (v) => setState(() => _silent = v),
                  ),
                  if (isFajr) ...[
                    const Text(
                      'الأذان الأول قبل الفجر',
                      style: TextStyle(color: Ui.dark, fontWeight: FontWeight.bold),
                    ),
                    switchRow(
                      'تفعيل الأذان الأول',
                      'تنبيه قبل موعد الفجر',
                      _firstAdhan,
                      (v) => setState(() => _firstAdhan = v),
                    ),
                    Text(
                      'المدة قبل الأذان: ${_minutesBefore.toInt()} دقيقة',
                      style: const TextStyle(color: Ui.sub),
                    ),
                    Slider(
                      value: _minutesBefore,
                      min: 5,
                      max: 60,
                      onChanged: (v) => setState(() => _minutesBefore = v),
                    ),
                  ],
                  const Text(
                    'مدة الوضع الصامت',
                    style: TextStyle(color: Ui.dark, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'من ٥ دقائق قبل الصلاة إلى ٢٠ دقيقة بعدها',
                    style: TextStyle(color: Ui.sub, fontSize: 12),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

Widget switchRow(
  String title,
  String desc,
  bool checked,
  ValueChanged<bool> onChanged,
) {
  return SwitchListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(
      title,
      style: const TextStyle(color: Ui.dark, fontWeight: FontWeight.w600, fontSize: 14),
    ),
    subtitle: Text(desc, style: const TextStyle(color: Ui.sub, fontSize: 11)),
    value: checked,
    onChanged: onChanged,
    activeThumbColor: Ui.gold,
    activeTrackColor: Ui.gold.withValues(alpha: .45),
  );
}
