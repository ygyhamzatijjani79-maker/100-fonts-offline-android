import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const FontStudioApp());

const baseStyleNames = <String>[
  'Bold', 'Italic', 'Bold Italic', 'Script', 'Bold Script',
  'Fraktur', 'Double-Struck', 'Sans Serif', 'Sans Serif Bold', 'Monospace'
];
const effectNames = <String>[
  'Plain', 'Underline', 'Double Underline', 'Strikethrough', 'Overline',
  'Dotted', 'Diaeresis', 'Ring Accent', 'Parenthesized', 'Bracketed'
];
class FontStyle {
  final int index;
  final String name;
  const FontStyle(this.index, this.name);
  int get unicodeStyle => index;
  int get family => index ~/ 10;
  String get category {
    if (family == 0 || family == 7) return 'Bold & Sans';
    if (family == 5 || family == 6) return 'Serif';
    if (family == 3 || family == 4) return 'Script';
    if (family == 8) return 'Display';
    if (family == 9) return 'Monospace';
    return 'Modern';
  }
}
final fontStyles = List.generate(
  100,
  (i) => FontStyle(i, '${baseStyleNames[i ~/ 10]} ${effectNames[i % 10]}'),
);
const ink=Color(0xFF10152B), muted=Color(0xFF77809A), violet=Color(0xFF6757E8), canvas=Color(0xFFF5F6FB);

class FontStudioApp extends StatelessWidget {
 const FontStudioApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'100 Fonts',theme:ThemeData(useMaterial3:true,scaffoldBackgroundColor:canvas,colorScheme:ColorScheme.fromSeed(seedColor:violet)),home:const HomePage());
}
class HomePage extends StatefulWidget {
 const HomePage({super.key});
 @override State<HomePage> createState()=>_HomePageState();
}
class _HomePageState extends State<HomePage> {
 final search=TextEditingController();
 String query='';
 int category=0;
 List<FontStyle> get results=>fontStyles.where((s){
  final q=s.name.toLowerCase().contains(query.toLowerCase());
  final c=category==0||(category==1&&s.category=='Bold & Sans')||(category==2&&s.category=='Serif')||(category==3&&s.category=='Script')||(category==4&&s.category=='Display')||(category==5&&s.category=='Monospace')||(category==6&&s.category=='Modern');
  return q&&c;
 }).toList();
 @override void dispose(){search.dispose();super.dispose();}
 void open(FontStyle s)=>Navigator.push(context,MaterialPageRoute(builder:(_)=>EditorPage(style:s)));
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:CustomScrollView(slivers:[
  SliverPadding(padding:const EdgeInsets.fromLTRB(20,18,20,12),sliver:SliverToBoxAdapter(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Row(children:[Container(width:46,height:46,decoration:BoxDecoration(color:ink,borderRadius:BorderRadius.circular(15)),child:const Icon(Icons.text_fields_rounded,color:Colors.white,size:27)),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('100 FONTS',style:TextStyle(fontSize:19,fontWeight:FontWeight.w900,letterSpacing:1.1,color:ink)),Text('OFFLINE FONT STUDIO',style:TextStyle(fontSize:10,letterSpacing:1.5,color:muted,fontWeight:FontWeight.w700))])),Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:7),decoration:BoxDecoration(color:Color(0xFFE8E5FF),borderRadius:BorderRadius.circular(30)),child:const Row(children:[Icon(Icons.wifi_off_rounded,color:violet,size:14),SizedBox(width:5),Text('OFFLINE',style:TextStyle(color:violet,fontSize:10,fontWeight:FontWeight.w800))]))]),
   const SizedBox(height:25),const Text('Make your words',style:TextStyle(fontSize:27,fontWeight:FontWeight.w900,color:ink,height:1.1)),const Text('stand out.',style:TextStyle(fontSize:27,fontWeight:FontWeight.w900,color:violet,height:1.1)),const SizedBox(height:8),const Text('Choose a style, write anything, and copy your new text.',style:TextStyle(color:muted,fontSize:13)),const SizedBox(height:20),
   Container(decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(16)),child:TextField(controller:search,onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(prefixIcon:const Icon(Icons.search_rounded,color:muted),hintText:'Search 100 styles...',border:InputBorder.none,suffixIcon:query.isEmpty?null:IconButton(icon:const Icon(Icons.close),onPressed:(){search.clear();setState(()=>query='');})))),
   const SizedBox(height:14),SizedBox(height:40,child:ListView(scrollDirection:Axis.horizontal,children:['All','Bold & Sans','Serif','Script','Display','Monospace','Modern'].asMap().entries.map((e)=>Padding(padding:const EdgeInsets.only(right:7),child:ChoiceChip(label:Text(e.value),selected:category==e.key,onSelected:(_)=>setState(()=>category=e.key),selectedColor:ink,backgroundColor:Colors.white,labelStyle:TextStyle(color:category==e.key?Colors.white:muted,fontSize:11,fontWeight:FontWeight.w700)))).toList())),
   const SizedBox(height:17),Row(children:[const Text('Explore styles',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:ink)),const Spacer(),Text(results.length.toString()+' STYLES',style:const TextStyle(color:muted,fontSize:10,fontWeight:FontWeight.w800))]),const SizedBox(height:6)
  ]))),
  SliverPadding(padding:const EdgeInsets.fromLTRB(20,4,20,28),sliver:SliverGrid(delegate:SliverChildBuilderDelegate((context,i){
   final s=results[i];
   return InkWell(borderRadius:BorderRadius.circular(17),onTap:()=>open(s),child:Ink(decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFFEAECF3))),child:Padding(padding:const EdgeInsets.all(13),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Row(children:[Container(width:25,height:25,alignment:Alignment.center,decoration:BoxDecoration(color:const Color(0xFFF0EEFF),borderRadius:BorderRadius.circular(8)),child:Text((s.index+1).toString(),style:const TextStyle(color:violet,fontSize:10,fontWeight:FontWeight.w900))),const Spacer(),const Icon(Icons.arrow_outward_rounded,size:15,color:muted)]),const Spacer(),
    FittedBox(fit:BoxFit.scaleDown,alignment:Alignment.centerLeft,child:Text(transformText('Your Text',s.unicodeStyle),maxLines:1,style:const TextStyle(fontFamily:'NotoSansMath',fontSize:19,color:ink,fontWeight:FontWeight.w700))),const SizedBox(height:7),Text(s.name,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:10,color:muted,fontWeight:FontWeight.w600))
   ]))));
  },childCount:results.length),gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,mainAxisSpacing:11,crossAxisSpacing:11,childAspectRatio:1.32)))
 ])));
}

class EditorPage extends StatefulWidget {
 final FontStyle style;
 const EditorPage({super.key,required this.style});
 @override State<EditorPage> createState()=>_EditorPageState();
}
class _EditorPageState extends State<EditorPage> {
 final controller=TextEditingController(text:'Your text looks amazing!');
 bool copied=false;
 String get output=>transformText(controller.text,widget.style.unicodeStyle);
 @override void dispose(){controller.dispose();super.dispose();}
 Future<void> copyText() async {
  await Clipboard.setData(ClipboardData(text:output));
  if(!mounted)return;
  setState(()=>copied=true);
  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Styled text copied to clipboard'),behavior:SnackBarBehavior.floating));
  Future.delayed(const Duration(seconds:2),(){if(mounted)setState(()=>copied=false);});
 }
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(leading:IconButton(icon:const Icon(Icons.arrow_back_rounded),onPressed:()=>Navigator.pop(context)),title:const Text('Text studio',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800,color:ink)),actions:[Padding(padding:const EdgeInsets.only(right:18),child:Center(child:Text((widget.style.index+1).toString()+'/100',style:const TextStyle(color:muted,fontSize:12,fontWeight:FontWeight.w700))))]),body:SafeArea(child:ListView(padding:const EdgeInsets.fromLTRB(20,12,20,28),children:[
  Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:ink,borderRadius:BorderRadius.circular(22)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('SELECTED STYLE',style:TextStyle(color:Color(0xFFB7B9D0),fontSize:10,letterSpacing:1.5,fontWeight:FontWeight.w800)),const SizedBox(height:9),Text(widget.style.name,style:const TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.w900)),const SizedBox(height:7),const Text('Unicode copyable style',style:TextStyle(color:Color(0xFFB7B9D0),fontSize:12))])),
  const SizedBox(height:22),const Text('Write your text',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:ink)),const SizedBox(height:9),
  Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFFE6E8F0))),child:TextField(controller:controller,onChanged:(_)=>setState((){}),minLines:5,maxLines:null,keyboardType:TextInputType.multiline,decoration:const InputDecoration(border:InputBorder.none,hintText:'Start typing here...'),style:const TextStyle(fontSize:16,color:ink,height:1.5))),
  const SizedBox(height:22),Row(children:[const Text('Your styled text',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,color:ink)),const Spacer(),const Text('LIVE PREVIEW',style:TextStyle(fontSize:9,letterSpacing:1.2,color:violet,fontWeight:FontWeight.w900))]),const SizedBox(height:9),
  Container(width:double.infinity,constraints:const BoxConstraints(minHeight:145),padding:const EdgeInsets.all(17),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17),border:Border.all(color:const Color(0xFFE6E8F0))),child:SelectableText(output.isEmpty?'Your result will appear here...':output,style:const TextStyle(fontFamily:'NotoSansMath',fontSize:20,height:1.55,color:ink,fontWeight:FontWeight.w600))),
  const SizedBox(height:15),SizedBox(height:54,child:FilledButton.icon(onPressed:output.isEmpty?null:copyText,style:FilledButton.styleFrom(backgroundColor:violet,foregroundColor:Colors.white,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15))),icon:Icon(copied?Icons.check_rounded:Icons.copy_rounded),label:Text(copied?'COPIED':'COPY STYLED TEXT',style:const TextStyle(fontWeight:FontWeight.w900,letterSpacing:.8)))),
  const SizedBox(height:13),const Text('Paste into WhatsApp, Telegram, or another app. Unicode support varies by character and device.',textAlign:TextAlign.center,style:TextStyle(color:muted,fontSize:11,height:1.5))
 ])));
}

String transformText(String input, int style) {
 final maps=< _Alphabet >[
  _Alphabet(0x1D400,0x1D41A,0x1D7CE),
  _Alphabet(0x1D434,0x1D44E,null,exceptions:{0x1D455:0x210E}),
  _Alphabet(0x1D468,0x1D482,null),
  _Alphabet(0x1D49C,0x1D4B6,null,exceptions:{0x1D49D:0x212C,0x1D4A0:0x2130,0x1D4A1:0x2131,0x1D4A3:0x210B,0x1D4A4:0x2110,0x1D4A7:0x2112,0x1D4A8:0x2133,0x1D4AD:0x211B}),
  _Alphabet(0x1D4D0,0x1D4EA,null),
  _Alphabet(0x1D504,0x1D51E,null,exceptions:{0x1D506:0x212D,0x1D50B:0x210C,0x1D50C:0x2111,0x1D515:0x211C,0x1D51D:0x2128}),
  _Alphabet(0x1D538,0x1D552,null,exceptions:{0x1D53A:0x2102,0x1D53F:0x210D,0x1D545:0x2115,0x1D547:0x2119,0x1D548:0x211A,0x1D549:0x211D,0x1D551:0x2124}),
  _Alphabet(0x1D5A0,0x1D5BA,null),
  _Alphabet(0x1D5D4,0x1D5EE,0x1D7E2),
  _Alphabet(0x1D670,0x1D68A,0x1D7F6),
 ];
 final family = (style ~/ 10).clamp(0, 9).toInt();
 final effect = style % 10;
 final a = maps[family];
 const marks = <int>[0,0x0332,0x0333,0x0336,0x0305,0x0307,0x0308,0x030A,0,0];
 final out = StringBuffer();
 for (final r in input.runes) {
  if (r == 32 || r == 10 || r == 9) { out.writeCharCode(r); continue; }
  int mapped = r;
  if (a.exceptions.containsKey(r)) {
   mapped = a.exceptions[r]!;
  } else if (r >= 65 && r <= 90) {
   mapped = a.upper + r - 65;
  } else if (r >= 97 && r <= 122) {
   mapped = a.lower + r - 97;
  } else if (r >= 48 && r <= 57 && a.digits != null) {
   mapped = a.digits! + r - 48;
  }
  if (effect == 8) {
   out.write('(');
   out.writeCharCode(mapped);
   out.write(')');
  } else if (effect == 9) {
   out.write('[');
   out.writeCharCode(mapped);
   out.write(']');
  } else {
   out.writeCharCode(mapped);
   if (marks[effect] != 0 && mapped != r || marks[effect] != 0 && (r >= 32 && r != 127)) {
    if (r >= 32 && r != 127) out.writeCharCode(marks[effect]);
   }
  }
 }
 return out.toString();
}
class _Alphabet {
 final int upper,lower;
 final int? digits;
 final Map<int,int> exceptions;
 final int digitMode;
 const _Alphabet(this.upper,this.lower,this.digits,{this.exceptions=const{},this.digitMode=0});
}
