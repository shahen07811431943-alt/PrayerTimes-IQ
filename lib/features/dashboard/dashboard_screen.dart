import 'package:flutter/material.dart';

/// Feature directory for the current app foundation.
/// Each destination will be routed to a real feature screen when implemented.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const features = <({String title, String subtitle, IconData icon})>[
    (title: 'مواقيت الصلاة', subtitle: 'الجدول والحساب والموقع', icon: Icons.schedule),
    (title: 'الأذان والتنبيهات', subtitle: 'تنبيه مستقل لكل صلاة', icon: Icons.notifications_active_outlined),
    (title: 'القرآن الكريم', subtitle: 'قراءة وبحث وحفظ الموضع', icon: Icons.menu_book_outlined),
    (title: 'الأذكار والأدعية', subtitle: 'أذكار يومية ومفضلة', icon: Icons.auto_awesome_outlined),
    (title: 'القبلة', subtitle: 'اتجاه القبلة والبوصلة', icon: Icons.explore_outlined),
    (title: 'التقويم الهجري', subtitle: 'المناسبات والتواريخ', icon: Icons.calendar_month_outlined),
    (title: 'رمضان والصيام', subtitle: 'السحور والإفطار والتذكير', icon: Icons.nightlight_round),
    (title: 'الحج والعمرة', subtitle: 'دليل المناسك والأدعية', icon: Icons.mosque_outlined),
    (title: 'المساجد', subtitle: 'المساجد والمواقع المحفوظة', icon: Icons.location_city_outlined),
    (title: 'الأدوات الإسلامية', subtitle: 'المسبحة والزكاة والأدوات', icon: Icons.calculate_outlined),
    (title: 'الإعدادات والخصوصية', subtitle: 'الموقع والبيانات المحلية والمظهر', icon: Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PrayerTimes-IQ'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('رفيقك الإسلامي اليومي', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('اختر القسم. بعض الأقسام ما زالت قيد التنفيذ، ولن نعرض محتوى غير موثق على أنه مكتمل.'),
          const SizedBox(height: 16),
          for (final feature in features)
            Card(
              child: ListTile(
                leading: Icon(feature.icon, size: 28),
                title: Text(feature.title),
                subtitle: Text(feature.subtitle),
                trailing: const Icon(Icons.chevron_left),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(feature.title + ' — سيُفعّل بعد إكمال القسم واختباره')),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
