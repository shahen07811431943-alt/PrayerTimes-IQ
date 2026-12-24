import 'package:flutter/material.dart';
class AppShell extends StatefulWidget{const AppShell({super.key});@override State<AppShell> createState()=>_AppState();}
class _AppState extends State<AppShell>{int tab=0;final p=const [Home(),Month(),Azkar(),Qibla(),Settings()];@override Widget build(BuildContext c)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(backgroundColor:T.bg,body:SafeArea(child:IndexedStack(index:tab,children:p)),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),backgroundColor:T.card,destinations:const [NavigationDestination(icon:Icon(Icons.home),label:'الرئيسية'),NavigationDestination(icon:Icon(Icons.calendar_month),label:'الشهر'),NavigationDestination(icon:Icon(Icons.auto_awesome),label:'الأذكار'),NavigationDestination(icon:Icon(Icons.explore),label:'القبلة'),NavigationDestination(icon:Icon(Icons.settings),label:'الإعدادات')])));}
class T{static const bg=Color(0xFFF5EDD8),card=Colors.white,dark=Color(0xFF3B2D1A),gold=Color(0xFF8A6A2F),muted=Color(0x993B2D1A),green=Color(0xFF4CAF50);}
class Pg extends StatelessWidget{const Pg(this.title,this.sub,this.icon,this.children,{super.key});final String title,sub;final IconData icon;final List<Widget> children;@override Widget build(BuildContext c)=>ListView(padding:const EdgeInsets.all(16),children:[Row(children:[Container(width:44,height:44,decoration:BoxDecoration(color:T.gold,borderRadius:BorderRadius.circular(14)),child:Icon(icon,color:Colors.white)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900,color:T.dark)),Text(sub,style:const TextStyle(fontSize:12,color:T.muted))]))]),const SizedBox(height:18),...children]);}
class CardX extends StatelessWidget{const CardX(this.child,{super.key});final Widget child;@override Widget build(BuildContext c)=>Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:T.card,borderRadius:BorderRadius.circular(18),border:Border.all(color:const Color(0xFFE8DDC7))),child:child);}
class H extends StatelessWidget{const H(this.t,{super.key});final String t;@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.only(bottom:10),child:Text(t,style:const TextStyle(fontSize:17,fontWeight:FontWeight.bold,color:T.dark)));}
class Prayer extends StatelessWidget{const Prayer(this.n,this.time,this.icon,{super.key,this.active=false});final String n,time;final IconData icon;final bool active;@override Widget build(BuildContext c)=>Padding(padding:const EdgeInsets.symmetric(vertical:7),child:Row(children:[Icon(icon,color:T.gold),const SizedBox(width:12),Expanded(child:Text(n,style:TextStyle(color:T.dark,fontWeight:active?FontWeight.bold:FontWeight.normal))),if(active)const Text('القادمة ',style:TextStyle(color:T.green,fontSize:11)),Text(time,textDirection:TextDirection.ltr,style:const TextStyle(color:T.dark,fontWeight:FontWeight.bold))]));}
class Home extends StatelessWidget{const Home({super.key});@override Widget build(BuildContext c)=>Pg('مواقيتي','أوقات الصلاة والأذكار • واجهة عربية',Icons.mosque,[Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[T.dark,T.gold]),borderRadius:BorderRadius.circular(24)),child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('التاريخ الهجري والميلادي',style:TextStyle(color:Color(0xFFE9D9B8))),SizedBox(height:18),Text('الصلاة القادمة',style:TextStyle(color:Color(0xFFE9D9B8))),Row(children:[Expanded(child:Text('المغرب',style:TextStyle(color:Colors.white,fontSize:30,fontWeight:FontWeight.bold))),Text('05:12 م',style:TextStyle(color:Colors.white,fontSize:25,fontWeight:FontWeight.bold))]),Divider(color:Color(0x55FFFFFF)),Text('العد التنازلي للصلاة القادمة',style:TextStyle(color:Color(0xFFE9D9B8)))])),const SizedBox(height:16),const H('مواقيت اليوم'),const CardX(Column(children:[Prayer('الفجر','05:18 ص',Icons.nightlight),Divider(color:T.bg),Prayer('الشروق','06:48 ص',Icons.wb_twilight),Divider(color:T.bg),Prayer('الظهر','12:05 م',Icons.wb_sunny),Divider(color:T.bg),Prayer('العصر','03:02 م',Icons.sunny),Divider(color:T.bg),Prayer('المغرب','05:12 م',Icons.wb_twilight,active:true),Divider(color:T.bg),Prayer('العشاء','06:38 م',Icons.nights_stay)])),const SizedBox(height:16),const H('خدمات مواقيتي'),const CardX(Column(children:[ListTile(title:Text('جدول مواقيت الشهر'),leading:Icon(Icons.calendar_month,color:T.gold)),ListTile(title:Text('الأذكار والأدعية'),leading:Icon(Icons.auto_awesome,color:T.gold)),ListTile(title:Text('اتجاه القبلة'),leading:Icon(Icons.explore,color:T.gold)),ListTile(title:Text('إعدادات الأذان'),leading:Icon(Icons.notifications,color:T.gold))])),const CardX(Text('الأوقات الظاهرة نموذج UI فقط، يجب ربطها ببيانات المصدر الأصلية قبل اعتمادها.',style:TextStyle(color:T.muted,height:1.5)))]);}
class Month extends StatelessWidget {
 const Month({super.key});
 @override Widget build(BuildContext c)=>Pg('جدول مواقيت الشهر','عرض الشهر • المواقيت الستة',Icons.calendar_month,[
  const CardX(Text('الشهر الحالي • اختيار الشهر')),
  SingleChildScrollView(scrollDirection:Axis.horizontal,child:DataTable(
   columns:const ['اليوم','فجر','شروق','ظهر','عصر','مغرب','عشاء'].map((x)=>DataColumn(label:Text(x,style:const TextStyle(color:T.gold,fontSize:11)))).toList(),
   rows:List.generate(30,(i)=>DataRow(cells:[
    DataCell(Text('${i+1}',style:const TextStyle(fontSize:11,color:T.dark))),
    ...['05:18','06:48','12:05','15:02','17:12','18:38'].map((x)=>DataCell(Text(x,style:const TextStyle(fontSize:11,color:T.dark))))
   ]))
  )),
  const CardX(Text('جدول عرض تجريبي؛ يجب ربطه بالبيانات المعتمدة وحساب الموقع.',style:TextStyle(color:T.muted)))
 ]);
}
class Azkar extends StatefulWidget{const Azkar({super.key});@override State<Azkar> createState()=>_AzkarState();}
class _AzkarState extends State<Azkar>{int cat=0,count=0;final cats=['الصباح','المساء','بعد الصلاة','أدعية قرآنية','أدعية نبوية','المفضلة','النوم','الاستيقاظ','المسجد','الوضوء','السفر','الاستغفار','التسبيح','الصلاة على النبي','الرزق','الكرب','الشفاء','الوالدان','البيت','متنوعة'];@override Widget build(BuildContext c)=>Pg('الأذكار والأدعية','تصنيفات • مفضلة • عداد',Icons.auto_awesome,[Wrap(spacing:6,runSpacing:6,children:cats.asMap().entries.map((e)=>ChoiceChip(label:Text(e.value),selected:cat==e.key,onSelected:(_)=>setState(()=>cat=e.key),selectedColor:T.gold.withValues(alpha:.2))).toList()),const SizedBox(height:12),CardX(Column(children:[Text('أذكار '+cats[cat],style:const TextStyle(fontWeight:FontWeight.bold,color:T.dark)),const Divider(height:25),const Text('اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ وَحُسْنِ عِبَادَتِكَ',textAlign:TextAlign.center,style:TextStyle(fontSize:22,height:2,color:T.dark,fontWeight:FontWeight.bold)),const Text('نموذج نصي • ربط محتوى الأذكار الأصلي لاحقًا',style:TextStyle(color:T.muted,fontSize:11)),Text(count.toString(),style:const TextStyle(fontSize:32,color:T.gold)),FilledButton(onPressed:()=>setState(()=>count++),child:const Text('تسبيح')),TextButton(onPressed:()=>setState(()=>count=0),child:const Text('إعادة'))]))]);}
class Qibla extends StatelessWidget {
  const Qibla({super.key});
  @override
  Widget build(BuildContext c) => Pg('اتجاه القبلة','البوصلة • زاوية الاتجاه',Icons.explore,[
    const CardX(Column(children:[
      Text('وجّه الجهاز نحو القبلة',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold,color:T.dark)),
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
