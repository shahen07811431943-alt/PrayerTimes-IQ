import 'dart:convert';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/local_prayer_timetable.dart';
import 'azkar_screen.dart';
class AppShell extends StatefulWidget{const AppShell({super.key});@override State<AppShell> createState()=>_AppState();}
class _AppState extends State<AppShell> {
  int tab = 0;
  final List<Widget> pages = const [Home(), Azkar(), Qibla(), Month(), Settings()];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: T.bg,
        body: SafeArea(child: IndexedStack(index: tab, children: pages)),
        bottomNavigationBar: NavigationBarTheme(
          data: NavigationBarThemeData(
            height: 82,
            backgroundColor: Colors.white,
            indicatorColor: T.gold,
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                color: selected ? T.gold : const Color(0xFF77766F),
              );
            }),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return IconThemeData(
                size: 22,
                color: selected ? Colors.white : const Color(0xFF77766F),
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: tab,
            onDestinationSelected: (value) => setState(() => tab = value),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
              NavigationDestination(icon: Icon(Icons.menu_book), label: 'الأذكار'),
              NavigationDestination(icon: Icon(Icons.explore), label: 'القبلة'),
              NavigationDestination(icon: Icon(Icons.calendar_month), label: 'الشهر'),
              NavigationDestination(icon: Icon(Icons.settings), label: 'الإعدادات'),
            ],
          ),
        ),
      ),
    );
  }
}

class T{static const bg=Color(0xFFF5EDD8),card=Colors.white,dark=Color(0xFF3B2D1A),gold=Color(0xFF8A6A2F),muted=Color(0x993B2D1A),green=Color(0xFF4CAF50);}
class Pg extends StatelessWidget{const Pg(this.title,this.sub,this.icon,this.children,{super.key});final String title,sub;final IconData icon;final List<Widget> children;@override Widget build(BuildContext c)=>ListView(padding:const EdgeInsets.all(16),children:[Row(children:[Container(width:44,height:44,decoration:BoxDecoration(color:T.gold,borderRadius:BorderRadius.circular(14)),child:Icon(icon,color:Colors.white)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900,color:T.dark)),Text(sub,style:const TextStyle(fontSize:12,color:T.muted))]))]),const SizedBox(height:18),...children]);}
class CardX extends StatelessWidget{const CardX(this.child,{super.key});final Widget child;@override Widget build(BuildContext c)=>Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(18),border:Border.all(color:const Color(0xFFE8DDC7))),child:child);}
class H extends StatelessWidget{const H(this.t,{super.key});final String t;@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.only(bottom:10),child:Text(t,style:const TextStyle(fontSize:17,fontWeight:FontWeight.bold,color:T.dark)));}
class Prayer extends StatelessWidget{const Prayer(this.n,this.time,this.icon,{super.key,this.active=false});final String n,time;final IconData icon;final bool active;@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.symmetric(vertical:7),child:Row(children:[Icon(icon,color:T.gold),const SizedBox(width:12),Expanded(child:Text(n,style:TextStyle(color:T.dark,fontWeight:active?FontWeight.bold:FontWeight.normal))),if(active)const Text('القادمة ',style:TextStyle(color:T.green,fontSize:11)),Text(time,textDirection:TextDirection.ltr,style:const TextStyle(color:T.dark,fontWeight:FontWeight.bold))]));}
class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  DateTime now = DateTime.now();
  LocalPrayerTimetable? timetable;
  Timer? clockTimer;
  @override void initState(){super.initState(); LocalPrayerTimetable.load().then((v){if(mounted)setState(()=>timetable=v);}); clockTimer=Timer.periodic(const Duration(seconds:1),(_){if(mounted)setState(()=>now=DateTime.now());});}
  @override void dispose(){clockTimer?.cancel();super.dispose();}
  List<String> get currentTimes=>timetable?.forMonthDay(now.month,now.day)?.prayerTimes??prayerTimes;
  int get nextPrayer {for(var i=0;i<currentTimes.length;i++){final p=currentTimes[i].split(':');final d=DateTime(now.year,now.month,now.day,int.parse(p[0]),int.parse(p[1]));if(d.isAfter(now))return i;}return 0;}
  Duration get nextDuration {final p=currentTimes[nextPrayer].split(':');var d=DateTime(now.year,now.month,now.day,int.parse(p[0]),int.parse(p[1]));if(!d.isAfter(now))d=d.add(const Duration(days:1));return d.difference(now);}
  String get countdown => '${nextDuration.inHours.toString().padLeft(2, '0')}:${(nextDuration.inMinutes % 60).toString().padLeft(2, '0')}:${(nextDuration.inSeconds % 60).toString().padLeft(2, '0')}';

  static const prayerNames = ['الفجر', 'الشروق', 'الظهر', 'العصر', 'المغرب', 'العشاء'];
  static const prayerTimes = ['05:18', '06:48', '12:05', '15:02', '17:12', '18:38'];

  @override
  Widget build(BuildContext context) {
    final date = '${_weekday(now.weekday)}، ${now.day} ${_month(now.month)} ${now.year}';
    final time = '${_two(now.hour % 12 == 0 ? 12 : now.hour % 12)}:${_two(now.minute)}:${_two(now.second)} ${now.hour >= 12 ? 'م' : 'ص'}';
    return Container(
      color: T.bg,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        children: [
          const SizedBox(height: 55),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('🌙', style: TextStyle(fontSize: 34)),
            Text('✨', style: TextStyle(fontSize: 26)),
          ]),
          const SizedBox(height: 14),
          Text(date, textAlign: TextAlign.center,
              style: const TextStyle(color: T.muted, fontSize: 16)),
          Text(time, textAlign: TextAlign.center,
              style: const TextStyle(color: T.dark, fontSize: 48, fontWeight: FontWeight.bold)),
          Text('الوقت المتبقي لـ ${prayerNames[nextPrayer]}:', textAlign: TextAlign.center,
              style: TextStyle(color: T.muted, fontSize: 13)),
          Text(countdown, textDirection: TextDirection.ltr, textAlign: TextAlign.center,
              style: TextStyle(color: T.gold, fontSize: 60, fontWeight: FontWeight.w900)),
          const SizedBox(height: 25),
          ...List.generate(prayerNames.length, (i) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Material(
              color: i == nextPrayer ? T.gold : T.card.withValues(alpha: .85),
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _showPrayerCalendar(context, prayerNames[i]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('${currentTimes[i]} ${i < 2 ? 'ص' : 'م'}',
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(color: T.dark, fontSize: 20)),
                    Text(prayerNames[i],
                        style: const TextStyle(color: T.dark, fontSize: 20, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
            ),
          )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showPrayerCalendar(BuildContext context, String prayer) {
    final index = prayerNames.indexOf(prayer);
    final monthDays = DateTime(now.year, now.month + 1, 0).day;
    showDialog<void>(context: context, builder: (dialogContext) => Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        backgroundColor: T.bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('تقويم صلاة $prayer', style: const TextStyle(color: T.dark, fontWeight: FontWeight.w900)),
        content: SizedBox(width: 320, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${_month(now.month)} ${now.year} • وقت اليوم ${currentTimes[index]}', style: const TextStyle(color: T.gold, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Flexible(child: ListView.builder(shrinkWrap: true, itemCount: monthDays, itemBuilder: (_, dayIndex) {
            final day = dayIndex + 1;
            final dayTimes = timetable?.forMonthDay(now.month, day)?.prayerTimes;
            final value = dayTimes != null && index < dayTimes.length ? dayTimes[index] : '--:--';
            final isToday = day == now.day;
            return Container(margin: const EdgeInsets.only(bottom: 4), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: isToday ? T.gold.withValues(alpha: .16) : Colors.white, borderRadius: BorderRadius.circular(10)), child: Row(children: [Text('اليوم $day', style: TextStyle(color: T.dark, fontWeight: isToday ? FontWeight.bold : FontWeight.normal)), const Spacer(), Text(value, textDirection: TextDirection.ltr, style: const TextStyle(color: T.dark, fontWeight: FontWeight.bold))]));
          })),
        ])),
        actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إغلاق', style: TextStyle(color: T.gold)))],
      ),
    ));
  }

  String _two(int n) => n.toString().padLeft(2, '0');
  String _weekday(int d) => const ['الاثنين','الثلاثاء','الأربعاء','الخميس','الجمعة','السبت','الأحد'][d-1];
  String _month(int m) => const ['يناير','فبراير','مارس','أبريل','مايو','يونيو','يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'][m-1];
}
class Month extends StatefulWidget {
 const Month({super.key});
 @override State<Month> createState()=>_MonthState();
}
class _MonthState extends State<Month>{
 LocalPrayerTimetable? timetable;
 @override void initState(){super.initState();LocalPrayerTimetable.load().then((v){if(mounted)setState(()=>timetable=v);});}
 @override Widget build(BuildContext c)=>Pg('جدول مواقيت الشهر','عرض الشهر • المواقيت الستة',Icons.calendar_month,[
  const CardX(Text('الشهر الحالي • مواقيت الأيام الستة')),
  SingleChildScrollView(scrollDirection:Axis.horizontal,child:DataTable(
   columns:const ['اليوم','فجر','شروق','ظهر','عصر','مغرب','عشاء'].map((x)=>DataColumn(label:Text(x,style:const TextStyle(color:T.gold,fontSize:11)))).toList(),
   rows:List.generate(DateTime.now().month==2?28:DateTime(DateTime.now().year,DateTime.now().month+1,0).day,(i)=>DataRow(cells:[
    DataCell(Text('${i+1}',style:const TextStyle(fontSize:11,color:T.dark))),
    ...((timetable?.forMonthDay(DateTime.now().month,i+1)?.prayerTimes)??['--:--','--:--','--:--','--:--','--:--','--:--']).map((x)=>DataCell(Text(x,style:const TextStyle(fontSize:11,color:T.dark))))
   ]))
  )),
  const CardX(Text('الجدول المحلي الأصلي • الوقت بصيغة 24 ساعة',style:TextStyle(color:T.muted)))
 ]);
}
class Qibla extends StatelessWidget {
  const Qibla({super.key});
  @override
  Widget build(BuildContext c) => Pg('اتجاه القبلة','البوصلة • زاوية الاتجاه',Icons.explore,[
    CardX(Column(children:[
      const Text('وجّه الجهاز نحو القبلة',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold,color:T.dark)),
      SizedBox(height:20),
      SizedBox(width:240,height:240,child:CustomPaint(painter:CompassPainter())),
      Text('زاوية القبلة: —° من الشمال',style:TextStyle(color:T.gold,fontSize:18,fontWeight:FontWeight.bold)),
      Text('هذه رسمة UI؛ الاتجاه الحقيقي يحتاج GPS وحساس البوصلة.',textAlign:TextAlign.center,style:TextStyle(color:T.muted))
    ]))
  ]);
}
class CompassPainter extends CustomPainter{@override void paint(Canvas c,Size s){final o=Offset(s.width/2,s.height/2),r=s.width*.45;c.drawCircle(o,r,Paint()..color=T.gold..style=PaintingStyle.stroke..strokeWidth=4);c.drawLine(o,Offset(o.dx,o.dy-r+20),Paint()..color=T.gold..strokeWidth=9..strokeCap=StrokeCap.round);c.drawCircle(o,8,Paint()..color=T.dark);}@override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;}
class Settings extends StatefulWidget{const Settings({super.key});@override State<Settings> createState()=>_SettingsState();}
class _SettingsState extends State<Settings> {
  bool fajr=true,all=true,vibrate=true,silent=false,gps=false;
  double brightness=.7;
  @override void initState(){super.initState();_restoreSettings();}
  Future<void> _restoreSettings()async{final p=await SharedPreferences.getInstance();if(!mounted)return;setState((){fajr=p.getBool('settings_fajr')??true;all=p.getBool('settings_all_prayers')??true;vibrate=p.getBool('settings_vibrate')??true;silent=p.getBool('settings_silent')??false;gps=p.getBool('settings_gps')??false;brightness=p.getDouble('settings_brightness')??.7;});}
  Future<void> _saveSetting(String key,Object value)async{final p=await SharedPreferences.getInstance();if(value is bool)await p.setBool(key,value);else if(value is double)await p.setDouble(key,value);}
  Widget sw(String t,String d,bool v,ValueChanged<bool> cb)=>Row(children:[
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(t,style:const TextStyle(fontWeight:FontWeight.bold,color:T.dark)),
      Text(d,style:const TextStyle(fontSize:11,color:T.muted))
    ])),
    Switch(value:v,onChanged:cb,activeThumbColor:T.gold)
  ]);
  @override
  Widget build(BuildContext c)=>Pg('إعدادات مواقيتي','الأذان • الموقع • التخصيص',Icons.settings,[
    const H('إعدادات الأذان'),
    CardX(Column(children:[
      sw('أذان الفجر','تنبيه منفصل',fajr,(x){setState(()=>fajr=x);_saveSetting('settings_fajr',x);}),
      const Divider(),
      sw('بقية الصلوات','تشغيل تنبيهات الصلاة',all,(x){setState(()=>all=x);_saveSetting('settings_all_prayers',x);}),
      const Divider(),
      sw('الاهتزاز','اهتزاز عند التنبيه',vibrate,(x){setState(()=>vibrate=x);_saveSetting('settings_vibrate',x);}),
      const Divider(),
      sw('الصامت التلقائي','كتم الصوت وقت الصلاة',silent,(x){setState(()=>silent=x);_saveSetting('settings_silent',x);}),
      const ListTile(title:Text('اختيار المؤذن'),subtitle:Text('حمادي عبد الله'),trailing:Icon(Icons.music_note,color:T.gold))
    ])),
    const SizedBox(height:14),
    const H('الموقع والحساب'),
    CardX(Column(children:[
      sw('GPS','موقع الجهاز بعد الإذن',gps,(x){setState(()=>gps=x);_saveSetting('settings_gps',x);}),
      const ListTile(title:Text('الموقع اليدوي'),subtitle:Text('خط العرض والطول والارتفاع'),trailing:Icon(Icons.location_on,color:T.gold)),
      const ListTile(title:Text('طريقة الحساب'),subtitle:Text('الزاوية والتصحيح المحلي'),trailing:Icon(Icons.calculate,color:T.gold)),
      const ListTile(title:Text('مذهب العصر'),subtitle:Text('قياسي أو حنفي'),trailing:Icon(Icons.tune,color:T.gold))
    ])),
    const SizedBox(height:14),
    const H('سطوع الشاشة'),
    CardX(Column(children:[
      Row(children:[const Text('السطوع'),const Spacer(),Text(brightness.toStringAsFixed(1),style:const TextStyle(color:T.gold))]),
      Slider(value:brightness,onChanged:(x){setState(()=>brightness=x);_saveSetting('settings_brightness',x);},activeColor:T.gold)
    ])),
    const H('التطبيق والخصوصية'),
    const CardX(Column(children:[
      ListTile(title:Text('اللغة'),subtitle:Text('العربية RTL'),trailing:Icon(Icons.language,color:T.gold)),
      ListTile(title:Text('الأذونات'),subtitle:Text('الإشعارات والمنبهات الدقيقة والموقع'),trailing:Icon(Icons.security,color:T.gold)),
      ListTile(title:Text('البيانات المحلية'),subtitle:Text('العمل دون اتصال'),trailing:Icon(Icons.cloud_off,color:T.gold))
    ]))
  ]);
}
