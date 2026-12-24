import 'package:flutter/material.dart';

/// Presentation-only stage: complete Arabic RTL navigation and screen layouts.
/// Feature data and platform actions are intentionally not connected yet.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;
  final _pages = const [HomeUiScreen(), FeatureCatalogScreen(), ToolsUiScreen(), SettingsUiScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: _pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view_rounded), label: 'الأقسام'),
          NavigationDestination(icon: Icon(Icons.widgets_outlined), selectedIcon: Icon(Icons.widgets), label: 'الأدوات'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

const _green = Color(0xFF145B48);
const _ink = Color(0xFF183329);
const _muted = Color(0xFF68766F);
const _canvas = Color(0xFFF4F6F2);

class _PageFrame extends StatelessWidget {
  const _PageFrame({required this.title, required this.subtitle, required this.child, this.icon = Icons.mosque_outlined});
  final String title;
  final String subtitle;
  final Widget child;
  final IconData icon;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
    children: [
      Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: Colors.white)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: _ink)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: _muted)),
        ])),
      ]),
      const SizedBox(height: 22),
      child,
    ],
  );
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child, this.padding = 16});
  final Widget child;
  final double padding;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE5EBE6))),
    child: child,
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, {this.trailing});
  final String text;
  final String? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(children: [
      Text(text, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: _ink)),
      const Spacer(),
      if (trailing != null) Text(trailing!, style: const TextStyle(color: _muted, fontSize: 12)),
    ]),
  );
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5EBE6))),
      child: Row(children: [
        Container(width: 46, height: 46, decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(15)), child: Icon(icon, color: color, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: _ink)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: _muted)),
        ])),
        const Icon(Icons.chevron_left, color: _muted),
      ]),
    ),
  );
}

class HomeUiScreen extends StatelessWidget {
  const HomeUiScreen({super.key});
  @override
  Widget build(BuildContext context) => _PageFrame(
    title: 'السلام عليكم', subtitle: 'رفيقك الإسلامي اليومي • قراچ، العراق', icon: Icons.waving_hand_outlined,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [_green, Color(0xFF28765D)], begin: Alignment.topRight, end: Alignment.bottomLeft), borderRadius: BorderRadius.circular(26)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('الأربعاء • ٢٤ كانون الأول ٢٠٢٦', style: TextStyle(color: Color(0xFFD7E9DF))),
          SizedBox(height: 18),
          Text('الصلاة القادمة', style: TextStyle(color: Color(0xFFD7E9DF), fontSize: 14)),
          SizedBox(height: 5),
          Row(children: [Expanded(child: Text('المغرب', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800))), Text('05:12 م', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w700))]),
          SizedBox(height: 16),
          Divider(color: Color(0x55FFFFFF)),
          Row(children: [Icon(Icons.timer_outlined, color: Color(0xFFD7E9DF), size: 18), SizedBox(width: 8), Text('العد التنازلي سيُربط بالمواقيت لاحقًا', style: TextStyle(color: Color(0xFFD7E9DF), fontSize: 12))]),
        ]),
      ),
      const SizedBox(height: 22),
      const _SectionTitle('مواقيت اليوم', trailing: 'عرض الجدول'),
      const _Panel(child: Column(children: [
        _PrayerRow('الفجر', '05:18 ص', Icons.nightlight_outlined),
        Divider(height: 18),
        _PrayerRow('الشروق', '06:48 ص', Icons.wb_twilight),
        Divider(height: 18),
        _PrayerRow('الظهر', '12:05 م', Icons.wb_sunny_outlined),
        Divider(height: 18),
        _PrayerRow('العصر', '03:02 م', Icons.sunny),
        Divider(height: 18),
        _PrayerRow('المغرب', '05:12 م', Icons.wb_twilight, active: true),
        Divider(height: 18),
        _PrayerRow('العشاء', '06:38 م', Icons.nights_stay_outlined),
      ])),
      const SizedBox(height: 22),
      const _SectionTitle('وصول سريع'),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.8, children: [
        _QuickCard('القرآن الكريم', Icons.menu_book, const Color(0xFF28765D)),
        _QuickCard('الأذكار', Icons.auto_awesome, const Color(0xFF8B6B36)),
        _QuickCard('اتجاه القبلة', Icons.explore, const Color(0xFF496F9B)),
        _QuickCard('التقويم', Icons.calendar_month, const Color(0xFF7B6398)),
      ]),
      const SizedBox(height: 18),
      const _Panel(child: Row(children: [Icon(Icons.cloud_off_outlined, color: _green), SizedBox(width: 10), Expanded(child: Text('تصميم يعمل دون اتصال. ربط البيانات والخدمات في المرحلة التالية.', style: TextStyle(color: _muted, fontSize: 12, height: 1.5)))])),
    ]),
  );
}

class _PrayerRow extends StatelessWidget {
  const _PrayerRow(this.name, this.time, this.icon, {this.active = false});
  final String name, time;
  final IconData icon;
  final bool active;
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 38, height: 38, decoration: BoxDecoration(color: active ? const Color(0xFFE0F1E7) : const Color(0xFFF2F5F2), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: _green, size: 20)),
    const SizedBox(width: 12),
    Expanded(child: Text(name, style: TextStyle(fontWeight: active ? FontWeight.w800 : FontWeight.w600, color: _ink))),
    if (active) const Padding(padding: EdgeInsetsDirectional.only(end: 8), child: Text('القادمة', style: TextStyle(fontSize: 11, color: _green, fontWeight: FontWeight.bold))),
    Text(time, textDirection: TextDirection.ltr, style: const TextStyle(fontWeight: FontWeight.w700, color: _ink)),
  ]);
}

class _QuickCard extends StatelessWidget {
  const _QuickCard(this.title, this.icon, this.color);
  final String title;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE5EBE6))),
    child: Row(children: [Icon(icon, color: color), const SizedBox(width: 9), Flexible(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _ink)))]),
  );
}

class FeatureCatalogScreen extends StatelessWidget {
  const FeatureCatalogScreen({super.key});
  static const items = [
    ('مواقيت الصلاة', 'جدول اليوم والشهر ومصادر الوقت', Icons.schedule, Color(0xFF145B48)),
    ('الحساب والموقع', 'طرق الحساب والمذهب والمدن المحفوظة', Icons.location_on_outlined, Color(0xFF496F9B)),
    ('الأذان والمنبهات', 'تنبيه مستقل وصوت واهتزاز لكل صلاة', Icons.notifications_active_outlined, Color(0xFF8B6B36)),
    ('القرآن الكريم', 'السور والأجزاء والبحث وحفظ القراءة', Icons.menu_book_outlined, Color(0xFF28765D)),
    ('الأذكار والأدعية', 'أذكار الصباح والمساء وبعد الصلاة', Icons.auto_awesome_outlined, Color(0xFF7B6398)),
    ('القبلة والبوصلة', 'الاتجاه والمعايرة وحالة المستشعر', Icons.explore_outlined, Color(0xFF496F9B)),
    ('التقويم الهجري', 'التاريخ الهجري والميلادي والمناسبات', Icons.calendar_month_outlined, Color(0xFF7B6398)),
    ('رمضان والصيام', 'السحور والإفطار وخطط الصيام', Icons.nightlight_round, Color(0xFF8B6B36)),
    ('الحج والعمرة', 'دليل المناسك وقوائم الاستعداد', Icons.mosque_outlined, Color(0xFF145B48)),
    ('المساجد', 'البحث والمواقع والمفضلة', Icons.location_city_outlined, Color(0xFF496F9B)),
    ('السفر والمواقع', 'المدن والرحلات وتغيير المنطقة الزمنية', Icons.flight_takeoff_outlined, Color(0xFF8B6B36)),
    ('المسبحة والزكاة', 'العداد والحاسبة والأدوات اليومية', Icons.calculate_outlined, Color(0xFF7B6398)),
    ('البحث والمفضلة', 'بحث شامل وعناصر محفوظة', Icons.search, Color(0xFF28765D)),
    ('التنزيلات والمحتوى', 'إدارة المحتوى للعمل دون اتصال', Icons.download_outlined, Color(0xFF496F9B)),
  ];
  @override
  Widget build(BuildContext context) => _PageFrame(title: 'كل الأقسام', subtitle: 'تصميم الصفحات مكتمل مبدئيًا • ربط الوظائف لاحقًا', icon: Icons.grid_view_rounded,
    child: Column(children: [
      for (final item in items) ...[
        _FeatureTile(title: item.$1, subtitle: item.$2, icon: item.$3, color: item.$4, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FeatureUiDetail(title: item.$1, icon: item.$3)))),
        const SizedBox(height: 10),
      ],
    ]),
  );
}

class FeatureUiDetail extends StatelessWidget {
  const FeatureUiDetail({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _canvas,
    appBar: AppBar(title: Text(title), backgroundColor: _canvas),
    body: _PageFrame(title: title, subtitle: 'واجهة القسم • الوظائف والبيانات ستُربط في المرحلة التالية', icon: icon,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _Panel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('مساحة القسم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: _ink)),
          const SizedBox(height: 8),
          Text('هذه الصفحة جاهزة من ناحية الهيكل البصري والتنقل. سيتم توصيل المحتوى الحقيقي والتخزين والصلاحيات والخدمات عند بدء مرحلة الربط.', style: const TextStyle(height: 1.7, color: _muted)),
          const SizedBox(height: 14),
          const _StatusChip('واجهة عرض فقط', icon: Icons.design_services_outlined),
        ])),
        const SizedBox(height: 18),
        const _SectionTitle('عناصر الواجهة'),
        const _Panel(child: Column(children: [
          _SettingRow('المحتوى الرئيسي', 'مساحة المحتوى والعناصر الخاصة بالقسم', Icons.view_agenda_outlined),
          Divider(height: 18),
          _SettingRow('خيارات القسم', 'إعدادات ومفضلة وعناصر تحكم', Icons.tune),
          Divider(height: 18),
          _SettingRow('الحالة والمساعدة', 'تنبيهات الإذن والاتصال والمصدر', Icons.info_outline),
        ])),
      ]),
    ),
  );
}

class ToolsUiScreen extends StatelessWidget {
  const ToolsUiScreen({super.key});
  @override
  Widget build(BuildContext context) => _PageFrame(title: 'الأدوات الإسلامية', subtitle: 'أدوات يومية في مكان واحد', icon: Icons.widgets_outlined,
    child: Column(children: [
      const _Panel(child: Row(children: [Icon(Icons.touch_app_outlined, color: _green), SizedBox(width: 10), Expanded(child: Text('اختر الأداة لفتح تصميمها. الحسابات والعدادات ستصبح تفاعلية في مرحلة الربط.', style: TextStyle(color: _muted, height: 1.5)))])),
      const SizedBox(height: 16),
      _FeatureTile(title: 'المسبحة الإلكترونية', subtitle: 'عداد، هدف، ذكر مختار وإعادة ضبط', icon: Icons.radio_button_checked, color: _green, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ToolDetailUi(title: 'المسبحة الإلكترونية', icon: Icons.radio_button_checked)))),
      const SizedBox(height: 10),
      _FeatureTile(title: 'حاسبة الزكاة', subtitle: 'النقد والذهب والفضة والخصوم والنصاب', icon: Icons.calculate_outlined, color: const Color(0xFF8B6B36), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ToolDetailUi(title: 'حاسبة الزكاة', icon: Icons.calculate_outlined)))),
      const SizedBox(height: 10),
      _FeatureTile(title: 'ورد القرآن والختمة', subtitle: 'هدف يومي وتقدم القراءة', icon: Icons.menu_book_outlined, color: const Color(0xFF7B6398), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ToolDetailUi(title: 'ورد القرآن والختمة', icon: Icons.menu_book_outlined)))),
      const SizedBox(height: 10),
      _FeatureTile(title: 'مشاركة وتصدير', subtitle: 'مشاركة المواقيت أو حفظ التقارير', icon: Icons.ios_share_outlined, color: const Color(0xFF496F9B), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ToolDetailUi(title: 'مشاركة وتصدير', icon: Icons.ios_share_outlined)))),
    ]),
  );
}

class ToolDetailUi extends StatelessWidget {
  const ToolDetailUi({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: _canvas, appBar: AppBar(title: Text(title)), body: _PageFrame(title: title, subtitle: 'تصميم جاهز للربط بالوظائف', icon: icon, child: const _Panel(child: Column(children: [
    _SettingRow('القيمة أو المدخل', 'مكان الحقل أو العداد', Icons.edit_outlined),
    Divider(height: 18),
    _SettingRow('النتيجة أو التقدم', 'منطقة النتيجة النهائية', Icons.insights_outlined),
    Divider(height: 18),
    _SettingRow('حفظ ومشاركة', 'خيارات حفظ النتائج محليًا', Icons.save_alt_outlined),
  ])))),
}

class SettingsUiScreen extends StatelessWidget {
  const SettingsUiScreen({super.key});
  @override
  Widget build(BuildContext context) => _PageFrame(title: 'الإعدادات', subtitle: 'تخصيص التطبيق وإدارة الخصوصية', icon: Icons.settings_outlined,
    child: Column(children: [
      const _Panel(child: Column(children: [
        _SettingRow('المظهر', 'فاتح • داكن • حسب النظام', Icons.palette_outlined),
        Divider(height: 18),
        _SettingRow('اللغة واتجاه العرض', 'العربية RTL • الإنجليزية', Icons.language),
        Divider(height: 18),
        _SettingRow('الخط وإمكانية الوصول', 'حجم النص والتباين', Icons.accessibility_new),
      ])),
      const SizedBox(height: 16),
      const _SectionTitle('المواقيت والموقع'),
      const _Panel(child: Column(children: [
        _SettingRow('المدينة والموقع', 'الموقع اليدوي أو GPS بإذن', Icons.location_on_outlined),
        Divider(height: 18),
        _SettingRow('طريقة الحساب', 'ملف الحساب وزوايا الفجر والعشاء', Icons.calculate_outlined),
        Divider(height: 18),
        _SettingRow('مذهب العصر', 'قياسي أو حنفي', Icons.sunny),
        Divider(height: 18),
        _SettingRow('تصحيحات المواقيت', 'تعديل مستقل لكل صلاة', Icons.tune),
      ])),
      const SizedBox(height: 16),
      const _SectionTitle('التنبيهات'),
      const _Panel(child: Column(children: [
        _SettingRow('إعدادات الأذان', 'الصوت والاهتزاز والتنبيه المسبق', Icons.notifications_active_outlined),
        Divider(height: 18),
        _SettingRow('صلاحيات النظام', 'الإشعارات والمنبه الدقيق وحالة الإذن', Icons.security_outlined),
      ])),
      const SizedBox(height: 16),
      const _SectionTitle('الخصوصية والبيانات'),
      const _Panel(child: Column(children: [
        _SettingRow('العمل دون اتصال', 'المحتوى المحلي وحالة التحديث', Icons.cloud_off_outlined),
        Divider(height: 18),
        _SettingRow('النسخ والتصدير', 'حفظ بيانات المستخدم محليًا', Icons.file_download_outlined),
        Divider(height: 18),
        _SettingRow('حذف البيانات', 'إدارة البيانات الشخصية المحفوظة', Icons.delete_outline),
        Divider(height: 18),
        _SettingRow('حول التطبيق والمصادر', 'الإصدارات والتراخيص والمراجع', Icons.info_outline),
      ])),
    ]),
  );
}

class _SettingRow extends StatelessWidget {
  const _SettingRow(this.title, this.subtitle, this.icon);
  final String title, subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: _green, size: 22), const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: _ink)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(fontSize: 12, color: _muted)),
    ])),
    const Icon(Icons.chevron_left, color: _muted),
  ]);
}

class _StatusChip extends StatelessWidget {
  const _StatusChip(this.label, {required this.icon});
  final String label;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: const Color(0xFFE0F1E7), borderRadius: BorderRadius.circular(30)), child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 16, color: _green), const SizedBox(width: 6), Text(label, style: const TextStyle(color: _green, fontWeight: FontWeight.w700, fontSize: 12))]));
}
