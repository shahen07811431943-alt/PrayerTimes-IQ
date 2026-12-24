import 'dart:convert';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import '../data/local_prayer_timetable.dart';
class AppShell extends StatefulWidget{const AppShell({super.key});@override State<AppShell> createState()=>_AppState();}
class _AppState extends State<AppShell>{int tab=0;final p=const [Home(),Month(),Azkar(),Qibla(),Settings()];@override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:T.bg,body:SafeArea(child:IndexedStack(index:tab,children:p)),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),backgroundColor:T.card,destinations:const [NavigationDestination(icon:Icon(Icons.home),label:'الرئيسية'),NavigationDestination(icon:Icon(Icons.calendar_month),label:'الشهر'),NavigationDestination(icon:Icon(Icons.auto_awesome),label:'الأذكار'),NavigationDestination(icon:Icon(Icons.explore),label:'القبلة'),NavigationDestination(icon:Icon(Icons.settings),label:'الإعدادات')])));}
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تقويم صلاة $prayer — شاشة التقويم الأصلية قيد النقل')),
    );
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
class Azkar extends StatefulWidget{const Azkar({super.key});@override State<Azkar> createState()=>_AzkarState();}
class _AzkarState extends State<Azkar>{
 List<dynamic> contents=[],supplications=[];int category=1,count=0;bool loading=true;String? loadError;
 @override void initState(){super.initState();_loadOriginal();}
 Future<void> _loadOriginal()async{try{final loadedContents=jsonDecode(await rootBundle.loadString('assets/moakete/contents.json')) as List<dynamic>;final loadedSupplications=jsonDecode(await rootBundle.loadString('assets/moakete/supplications.json')) as List<dynamic>;if(loadedContents.isEmpty||loadedSupplications.isEmpty){throw const FormatException('ملفات الأذكار فارغة');}contents=loadedContents;supplications=loadedSupplications;}catch(e,st){loadError=e.toString();debugPrint('Azkar load error: $e\\n$st');}if(mounted)setState(()=>loading=false);}
 @override Widget build(BuildContext c){final ids=contents.map((x)=>x['categoryId']).toSet().toList()..sort();final selected=contents.where((x)=>x['categoryId']==category).toList();return Pg('الأذكار والأدعية','محتوى الأذكار الأصلي • التصنيفات • عداد التكرار',Icons.auto_awesome,[if(loading)const Center(child:CircularProgressIndicator(color:T.gold)),if(loadError!=null)CardX(Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('تعذّر تحميل الأذكار',style:TextStyle(color:Colors.red,fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:8),Text(loadError!,style:const TextStyle(color:T.dark)),const SizedBox(height:8),const Text('تحقق من ملفات assets/moakete في حزمة التطبيق.',style:TextStyle(color:T.muted))])),if(!loading&&loadError==null)Wrap(spacing:7,runSpacing:7,children:ids.map((id){final label=contents.firstWhere((x)=>x['categoryId']==id)['title'].toString();return ChoiceChip(label:Text(label),selected:category==id,selectedColor:T.gold.withValues(alpha:.2),onSelected:(_)=>setState(()=>category=id));}).toList()),const SizedBox(height:12),if(!loading&&loadError==null)...selected.map((item){final entries=supplications.where((x)=>x['contentId']==item['id']).toList();return CardX(Column(children:[Text(item['title'].toString(),style:const TextStyle(color:T.gold,fontWeight:FontWeight.bold,fontSize:17)),const Divider(height:22),...entries.map((entry)=>Column(children:[Text((entry['parts'] as List).map((p)=>p['text'].toString()).join('\n'),textAlign:TextAlign.center,style:const TextStyle(color:T.dark,fontSize:20,height:1.9)),Row(mainAxisAlignment:MainAxisAlignment.center,children:[IconButton(onPressed:()=>setState(()=>count=count>0?count-1:0),icon:const Icon(Icons.remove_circle_outline,color:T.gold)),Text('$count',style:const TextStyle(color:T.gold,fontSize:28,fontWeight:FontWeight.bold)),IconButton(onPressed:()=>setState(()=>count++),icon:const Icon(Icons.add_circle_outline,color:T.gold)),IconButton(onPressed:()=>setState(()=>count=0),icon:const Icon(Icons.refresh,color:T.gold))]),const Divider(height:24)]))]));})]);}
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
      sw('أذان الفجر','تنبيه منفصل',fajr,(x)=>setState(()=>fajr=x)),
      const Divider(),
      sw('بقية الصلوات','تشغيل تنبيهات الصلاة',all,(x)=>setState(()=>all=x)),
      const Divider(),
      sw('الاهتزاز','اهتزاز عند التنبيه',vibrate,(x)=>setState(()=>vibrate=x)),
      const Divider(),
      sw('الصامت التلقائي','كتم الصوت وقت الصلاة',silent,(x)=>setState(()=>silent=x)),
      const ListTile(title:Text('اختيار المؤذن'),subtitle:Text('حمادي عبد الله'),trailing:Icon(Icons.music_note,color:T.gold))
    ])),
    const SizedBox(height:14),
    const H('الموقع والحساب'),
    CardX(Column(children:[
      sw('GPS','موقع الجهاز بعد الإذن',gps,(x)=>setState(()=>gps=x)),
      const ListTile(title:Text('الموقع اليدوي'),subtitle:Text('خط العرض والطول والارتفاع'),trailing:Icon(Icons.location_on,color:T.gold)),
      const ListTile(title:Text('طريقة الحساب'),subtitle:Text('الزاوية والتصحيح المحلي'),trailing:Icon(Icons.calculate,color:T.gold)),
      const ListTile(title:Text('مذهب العصر'),subtitle:Text('قياسي أو حنفي'),trailing:Icon(Icons.tune,color:T.gold))
    ])),
    const SizedBox(height:14),
    const H('سطوع الشاشة'),
    CardX(Column(children:[
      Row(children:[const Text('السطوع'),const Spacer(),Text(brightness.toStringAsFixed(1),style:const TextStyle(color:T.gold))]),
      Slider(value:brightness,onChanged:(x)=>setState(()=>brightness=x),activeColor:T.gold)
    ])),
    const H('التطبيق والخصوصية'),
    const CardX(Column(children:[
      ListTile(title:Text('اللغة'),subtitle:Text('العربية RTL'),trailing:Icon(Icons.language,color:T.gold)),
      ListTile(title:Text('الأذونات'),subtitle:Text('الإشعارات والمنبهات الدقيقة والموقع'),trailing:Icon(Icons.security,color:T.gold)),
      ListTile(title:Text('البيانات المحلية'),subtitle:Text('العمل دون اتصال'),trailing:Icon(Icons.cloud_off,color:T.gold))
    ]))
  ]);
}
