import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _bg=Color(0xFFF5EDD8),_gold=Color(0xFF8A6A2F),_dark=Color(0xFF3B2D1A),_sub=Color(0x993B2D1A),_faint=Color(0x593B2D1A),_card=Colors.white,_main=Color(0xFF1A0800),_source=Color(0xFF8B5A2B),_fav=Color(0xFFF5C518);
const _intro='''إنَّ الحمد لله، نحمده ونستعينه ونستغفره ونعوذ بالله من شرور أنفسنا، ومن سيئات أعمالنا، من يهده الله فلا مضلَّ له، ومن يضلل فلا هادي له. وأشهد أن لا إله إلا الله وحده لا شريك له وأشهد أن محمداً عبده ورسوله.

اللهم صلِّ على محمد النبي الأمي، وعلى آل محمد، كما صليت على آل إبراهيم، وبارك على محمد النبي الأمي وعلى آل محمد، كما باركت على آل إبراهيم في العالمين، إنك حميد مجيد.

أما بعد:

فهذه الأذكار النبوية جمعتها مما صححه الإمام العلامة المحدث محمد ناصر الدين الألباني من كتبه المطبوعة رجاء أن يعم نفعها المسلمين والمسلمات.

وأسأل الله العظيم رب العرش الكريم أن ينفع بها من كتبها وقرأها ونشرها وجميع المسلمين.

راجي عفو ربه
أبو الحسن محمد بن حسن بن عبد الحميد الشيخ
غفر الله له ولوالديه ولجميع المسلمين''';
const _categories=[[-2,'مقدمة','📖'],[-3,'المفضلة','⭐'],[-1,'جميع\nالدعاء','♾'],[1,'الصباح\nوالمساء','🌤'],[2,'النوم','🌙'],[3,'الطهارة','🚿'],[4,'الأذان\nوالمسجد','🕌'],[5,'الصلاة','🕐'],[6,'السفر','✈'],[7,'اللباس','👕'],[8,'السلام','🤝'],[9,'الطعام\nوالشراب','🍽'],[10,'المعاملة','🏦'],[11,'الزواج','💍'],[12,'الخوف\nوالكرب','🫀'],[13,'المرض','🏥'],[14,'الموت','⏳'],[15,'الحج\nوالعمرة','🏡'],[16,'الحالات\nالمختلفة','🔆'],[17,'الآداب','🎓'],[18,'القرآن','📗'],[19,'الجمعة','📅'],[20,'العيد','🎊'],[21,'أحوال\nالجوية','☁']];
class Azkar extends StatefulWidget{const Azkar({super.key});@override State<Azkar> createState()=>_AzkarState();}
class _AzkarState extends State<Azkar>{
 List<Map<String,dynamic>> contents=[],supps=[];Set<String> favorites={};int? category;Map<String,dynamic>? content;bool searching=false,loading=true;String query='';
 @override void initState(){super.initState();_load();}
 Future<void> _load()async{try{contents=(jsonDecode(await rootBundle.loadString('assets/moakete/contents.json')) as List).cast<Map<String,dynamic>>();supps=(jsonDecode(await rootBundle.loadString('assets/moakete/supplications.json')) as List).cast<Map<String,dynamic>>();final prefs=await SharedPreferences.getInstance();favorites=prefs.getStringList('moakete_azkar_favorites')?.toSet()??{};}catch(e){debugPrint('Azkar assets/preferences: $e');}if(mounted)setState(()=>loading=false);}
 String key(Map s)=>'${s['contentId']}_${s['id']}';
 Future<void> toggle(Map s)async{setState(()=>favorites.contains(key(s))?favorites.remove(key(s)):favorites.add(key(s)));final prefs=await SharedPreferences.getInstance();await prefs.setStringList('moakete_azkar_favorites',favorites.toList());}
 List<Map<String,dynamic>> get filteredContents {if(category==-1)return contents;if(category==-3){final ids=supps.where((s)=>favorites.contains(key(s))).map((s)=>s['contentId']).toSet();return contents.where((c)=>ids.contains(c['id'])).toList();}return contents.where((c)=>c['categoryId']==category).toList();}
 List<Map<String,dynamic>> get listSupps=>content==null?[]:supps.where((s)=>s['contentId']==content!['id']).toList();
 Widget bar(String title,{VoidCallback? back,Widget? action})=>Column(children:[const SizedBox(height:35),SizedBox(height:56,child:Row(children:[IconButton(onPressed:back??()=>setState(()=>category=null),icon:const Icon(Icons.arrow_back,color:_dark)),Expanded(child:Text(title.replaceAll('\n',' '),style:const TextStyle(color:_dark,fontWeight:FontWeight.bold,fontSize:18))),if(action!=null)action]),),Divider(height:1,color:_dark.withValues(alpha:.08))]);
 @override Widget build(BuildContext c){if(loading)return const ColoredBox(color:_bg,child:Center(child:CircularProgressIndicator(color:_gold)));if(searching)return _search();if(content!=null)return _suppScreen();if(category!=null)return category==-2?_introScreen():_contentsScreen();return _categoriesScreen();}
 Widget _categoriesScreen()=>Container(color:_bg,child:Column(children:[bar('الأذكار والأدعية',back:()=>Navigator.maybePop(context),action:IconButton(onPressed:()=>setState(()=>searching=true),icon:const Icon(Icons.search,color:_dark))),Expanded(child:ListView(padding:const EdgeInsets.all(14),children:[for(int i=0;i<_categories.length;i+=3)Row(crossAxisAlignment:CrossAxisAlignment.start,children:[for(int j=i;j< i+3&&j<_categories.length;j++)Expanded(child:Padding(padding:EdgeInsets.only(left:j%3==i%3?0:0,right:10,bottom:10),child:_categoryCell(_categories[j]))),if(i+3>_categories.length)for(int k=0;k<3-(i+3-_categories.length);k++)const Expanded(child:SizedBox())])]))]));
  Widget _categoryCell(List cat) {
    final favCount = supps.where((s) => favorites.contains(key(s))).length;
    return AspectRatio(
      aspectRatio: 1,
      child: Material(
        color: _card.withValues(alpha: .75),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => category = cat[0] as int),
          child: Stack(children: [
            Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(cat[2] as String, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 4),
              Text(cat[1] as String, textAlign: TextAlign.center,
                style: const TextStyle(color: _dark, fontSize: 11, fontWeight: FontWeight.w500, height: 1.35)),
            ])),
            if (cat[0] == -3 && favCount > 0)
              Positioned(top: 6, right: 6, child: CircleAvatar(radius: 10, backgroundColor: _fav,
                child: Text('$favCount', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)))),
          ]),
        ),
      ),
    );
  }
 Widget _introScreen()=>Container(color:_bg,child:Column(children:[bar('مقدمة'),Expanded(child:SingleChildScrollView(padding:const EdgeInsets.all(20),child:const Text(_intro,style:TextStyle(color:_dark,fontSize:16,height:1.75),textAlign:TextAlign.justify)))]));
  Widget _contentsScreen() {
    final title = _categories.firstWhere((x) => x[0] == category)[1] as String;
    return Container(color: _bg, child: Column(children: [
      bar(title),
      Expanded(child: filteredContents.isEmpty
        ? const Center(child: Text('لا توجد أذكار في هذا التصنيف', style: TextStyle(color: _sub)))
        : ListView.separated(
          padding: const EdgeInsets.all(14),
          itemCount: filteredContents.length,
          itemBuilder: (c, i) {
            final item = filteredContents[i];
            final ss = supps.where((s) => s['contentId'] == item['id']).toList();
            final fc = ss.where((s) => favorites.contains(key(s))).length;
            return Material(
              color: _card.withValues(alpha: .75),
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() => content = item),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: _gold.withValues(alpha: .18), width: .8)),
                  child: Row(children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(item['title'], style: const TextStyle(color: _dark, fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('${ss.length} دعاء${fc > 0 ? ' · ⭐ $fc' : ''}', style: const TextStyle(color: _sub, fontSize: 12)),
                    ])),
                    const Text('›', style: TextStyle(color: _gold, fontSize: 22, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 8),
        )),
    ]));
  }
 Widget _suppScreen()=>Container(color:_bg,child:Column(children:[bar(content!['title'].toString()),Expanded(child:ListView.builder(padding:const EdgeInsets.fromLTRB(14,10,14,80),itemCount:listSupps.length,itemBuilder:(c,i)=>Padding(padding:const EdgeInsets.only(bottom:10),child:_zikrCard(listSupps[i]))))]));
 Widget _zikrCard(Map s){final parts=(s['parts'] as List).cast<Map<String,dynamic>>();final fav=favorites.contains(key(s));final hasMain=parts.any((p)=>p['type']=='main');return Container(width:double.infinity,padding:const EdgeInsets.fromLTRB(16,14,16,10),decoration:BoxDecoration(color:_card.withValues(alpha:fav ? .85 : .60),borderRadius:BorderRadius.circular(14),border:Border.all(color:fav?_fav.withValues(alpha:.60):hasMain?_gold.withValues(alpha:.30):_dark.withValues(alpha:.09),width:fav?1.5:hasMain?1:.5)),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[for(int i=0;i<parts.length;i++)..._part(parts[i],i,parts),const SizedBox(height:8),Divider(height:1,color:_gold.withValues(alpha:.12)),Align(alignment:Alignment.centerRight,child:IconButton(onPressed:()=>toggle(s),constraints:const BoxConstraints.tightFor(width:36,height:36),padding:EdgeInsets.zero,icon:Text(fav?'⭐':'☆',style:TextStyle(fontSize:20,color:fav?_fav:_faint))))]));}
 List<Widget> _part(Map p,int i,List<Map<String,dynamic>> all){final t=p['text'].toString().replaceAll('\r\n','\n').replaceAll('\r','\n').trim();switch(p['type']){case 'normal':return [Padding(padding:const EdgeInsets.only(bottom:6),child:Text(t,style:const TextStyle(color:_sub,fontSize:15,height:1.73),textAlign:TextAlign.justify))];case 'main':return [if(i>0&&all[i-1]['type']=='normal')Divider(color:_gold.withValues(alpha:.22),height:12),Padding(padding:const EdgeInsets.symmetric(vertical:4),child:Text(t,style:const TextStyle(color:_main,fontSize:20,fontWeight:FontWeight.bold,height:1.8),textAlign:TextAlign.justify))];case 'from':return [const SizedBox(height:6),Text(t,style:const TextStyle(color:_source,fontSize:13,fontWeight:FontWeight.w500),textAlign:TextAlign.end)];default:return [Text(t,style:const TextStyle(color:_dark))];}}
  Widget _search() {
    final q = query.toLowerCase();
    final results = query.trim().isEmpty ? <Map<String, dynamic>>[] : supps.where((s) {
      final title = contents.firstWhere((x) => x['id'] == s['contentId'], orElse: () => {'title': ''})['title'].toString();
      return (s['parts'] as List).any((p) => p['text'].toString().toLowerCase().contains(q)) || title.toLowerCase().contains(q);
    }).toList();

    Widget resultBody;
    if (query.trim().isEmpty) {
      resultBody = const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('🔍', style: TextStyle(fontSize: 48)),
        SizedBox(height: 14),
        Text('اكتب للبحث في نصوص الأذكار', style: TextStyle(color: _sub, fontSize: 16)),
      ]));
    } else if (results.isEmpty) {
      resultBody = Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('😔', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 14),
        Text('لا توجد نتائج لـ «$query»', style: const TextStyle(color: _sub, fontSize: 15)),
      ]));
    } else {
      resultBody = ListView(padding: const EdgeInsets.all(14), children: [
        Text('نتائج البحث: ${results.length}', style: TextStyle(color: _gold.withValues(alpha: .7), fontSize: 13), textAlign: TextAlign.end),
        for (final s in results) ...[
          Padding(padding: const EdgeInsets.only(bottom: 4, left: 4),
            child: Text(contents.firstWhere((x) => x['id'] == s['contentId'], orElse: () => {'title': ''})['title'].toString(),
              style: const TextStyle(color: _gold, fontSize: 12, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.only(bottom: 10), child: _zikrCard(s)),
        ],
      ]);
    }

    return Container(color: _bg, child: Column(children: [
      bar('', back: () => setState(() { searching = false; query = ''; }),
        action: Expanded(child: TextField(
          autofocus: true,
          textDirection: TextDirection.rtl,
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            hintText: 'ابحث في الأذكار...',
            filled: true,
            fillColor: _dark.withValues(alpha: .08),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          style: const TextStyle(color: _dark, fontSize: 15),
        ))),
      Expanded(child: resultBody),
    ]));
  }
}