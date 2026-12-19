import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
void main()=>runApp(PagiApp());
class PagiApp extends StatelessWidget{ @override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false, theme:ThemeData.dark().copyWith(scaffoldBackgroundColor:Colors.black), home:MainPage()); }
class MainPage extends StatefulWidget{ @override _M createState()=>_M(); }
class _M extends State<MainPage>{
int idx=0;
@override Widget build(BuildContext c){
return Scaffold(body: idx==0?Feed(): idx==2?UploadPage(): idx==4?ProfilePage(): Center(child:Text(['Home','Friends','','Inbox','Profile'][idx], style:TextStyle(fontSize:30))),
bottomNavigationBar: BottomNavigationBar(backgroundColor:Colors.black, selectedItemColor:Colors.white, unselectedItemColor:Colors.grey, currentIndex:idx, onTap:(i)=>setState(()=>idx=i), type:BottomNavigationBarType.fixed, items:[
BottomNavigationBarItem(icon:Icon(Icons.home), label:'Home'),
BottomNavigationBarItem(icon:Icon(Icons.people), label:'Friends'),
BottomNavigationBarItem(icon:Container(width:45, height:28, decoration:BoxDecoration(color:Colors.white, borderRadius:BorderRadius.circular(8), border:Border(left:BorderSide(color:Colors.cyan, width:3), right:BorderSide(color:Colors.pink, width:3))), child:Icon(Icons.add, color:Colors.black)), label:''),
BottomNavigationBarItem(icon:Stack(children:[Icon(Icons.chat_bubble_outline), Positioned(right:0, top:0, child:CircleAvatar(radius:8, backgroundColor:Colors.red, child:Text('6', style:TextStyle(fontSize:9))))]), label:'Inbox'),
BottomNavigationBarItem(icon:Icon(Icons.person_outline), label:'Profile'),
]));}
}
class Feed extends StatelessWidget{ @override Widget build(BuildContext c)=>PageView.builder(scrollDirection:Axis.vertical, itemCount:3, itemBuilder:(c,i)=>VideoCard(i:i)); }
class VideoCard extends StatefulWidget{ final int i; VideoCard({required this.i}); @override _V createState()=>_V(); }
class _V extends State<VideoCard> with SingleTickerProviderStateMixin{
late VideoPlayerController vc; late AnimationController ac; bool liked=false; bool saved=false; bool showHeart=false; bool following=false;
List<String> urls=['https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4','https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4','https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4'];
List<String> users=['Linda12','pagi_tz','mwanza_boy']; List<String> likes=['55.9K','125K','89.2K'];
@override void initState(){ super.initState(); ac=AnimationController(vsync:this, duration:Duration(seconds:3))..repeat(); vc=VideoPlayerController.networkUrl(Uri.parse(urls[widget.i]))..initialize().then((_) { setState((){}); vc.setLooping(true); vc.play(); }); }
@override void dispose(){ vc.dispose(); ac.dispose(); super.dispose(); }
void comments(){ showModalBottomSheet(context:context, backgroundColor:Colors.white, shape:RoundedRectangleBorder(borderRadius:BorderRadius.vertical(top:Radius.circular(12))), builder:(c)=>Container(height:400, padding:EdgeInsets.all(12), child:Column(children:[Text('Comments  1,382', style:TextStyle(color:Colors.black, fontWeight:FontWeight.bold)), ListTile(leading:CircleAvatar(child:Text('P')), title:Text('pagi_fan', style:TextStyle(color:Colors.black)), subtitle:Text('Hii ni kali sana 🔥', style:TextStyle(color:Colors.black))), ListTile(leading:CircleAvatar(child:Text('M')), title:Text('mwanza_girl', style:TextStyle(color:Colors.black)), subtitle:Text('Nimeipenda sana!', style:TextStyle(color:Colors.black)))]))); }
Widget act(IconData ic, String t, bool on, Color col, Function f){ return GestureDetector(onTap:()=>f(), child:Column(children:[Icon(ic, size:32, color:on?col:Colors.white), SizedBox(height:4), Text(t, style:TextStyle(fontSize:12, fontWeight:FontWeight.bold)), SizedBox(height:16)])); }
@override Widget build(BuildContext c){
return GestureDetector(onDoubleTap:(){ setState((){ liked=true; showHeart=true; }); Future.delayed(Duration(milliseconds:800), ()=>setState(()=>showHeart=false)); }, child:Stack(children:[
// VIDEO
Container(color:Colors.black, child:Center(child: vc.value.isInitialized? SizedBox.expand(child:FittedBox(fit:BoxFit.cover, child:SizedBox(width:vc.value.size.width, height:vc.value.size.height, child:VideoPlayer(vc)))): CircularProgressIndicator(color:Colors.white))),
// TOP - KAMA PICHA YAKO
Positioned(top:38, left:12, right:12, child:Row(children:[Container(padding:EdgeInsets.symmetric(horizontal:6, vertical:2), decoration:BoxDecoration(border:Border.all(color:Colors.white), borderRadius:BorderRadius.circular(4)), child:Text('LIVE', style:TextStyle(fontSize:12, fontWeight:FontWeight.bold))), SizedBox(width:10), Text('STEM', style:TextStyle(color:Colors.white60, fontWeight:FontWeight.bold)), SizedBox(width:12), Text('Community', style:TextStyle(color:Colors.white60, fontWeight:FontWeight.bold)), SizedBox(width:12), Text('Following', style:TextStyle(color:Colors.white60, fontWeight:FontWeight.bold)), SizedBox(width:12), Column(children:[Text('For You', style:TextStyle(fontWeight:FontWeight.bold, fontSize:16)), Container(height:2, width:30, color:Colors.white)]), Spacer(), Icon(Icons.search, size:26)])),
if(showHeart) Center(child:Icon(Icons.favorite, size:110, color:Colors.white)),
// RIGHT - KAMA PICHA YAKO
Positioned(bottom:90, right:10, child:Column(children:[
Stack(clipBehavior:Clip.none, children:[CircleAvatar(radius:24, backgroundColor:Colors.orange, child:Text(users[widget.i][0], style:TextStyle(fontSize:22, fontWeight:FontWeight.bold))), Positioned(bottom:-8, left:14, child:GestureDetector(onTap:()=>setState(()=>following=!following), child:CircleAvatar(radius:10, backgroundColor:following?Colors.white:Colors.red, child:Icon(following?Icons.check:Icons.add, size:14, color:following?Colors.red:Colors.white))))]),
SizedBox(height:22),
act(liked?Icons.favorite:Icons.favorite_border, likes[widget.i], liked, Colors.red, ()=>setState(()=>liked=!liked)),
act(Icons.chat_bubble, '1,382', false, Colors.white, comments),
act(saved?Icons.bookmark:Icons.bookmark_border, '10.6K', saved, Colors.yellow, ()=>setState(()=>saved=!saved)),
act(Icons.reply, '39.3K', false, Colors.white, (){}),
RotationTransition(turns:ac, child:CircleAvatar(radius:20, backgroundColor:Colors.black, child:CircleAvatar(radius:14, backgroundImage:NetworkImage('https://i.pravatar.cc/100?img=12'), child:Icon(Icons.music_note, size:14, color:Colors.white)))),
])),
// BOTTOM LEFT - KAMA PICHA YAKO
Positioned(bottom:8, left:10, right:80, child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
Container(padding:EdgeInsets.symmetric(horizontal:8, vertical:4), decoration:BoxDecoration(color:Colors.white24, borderRadius:BorderRadius.circular(6)), child:Row(mainAxisSize:MainAxisSize.min, children:[Icon(Icons.repeat, size:14), SizedBox(width:4), Text('Repost to followers', style:TextStyle(fontSize:12, fontWeight:FontWeight.bold))])),
SizedBox(height:8), Text(users[widget.i], style:TextStyle(fontWeight:FontWeight.bold, fontSize:18)),
SizedBox(height:6), Text('Open the "SSME" app, search for code 10821, and download its dynamic wall...more', maxLines:2, overflow:TextOverflow.ellipsis),
SizedBox(height:4), Container(padding:EdgeInsets.symmetric(horizontal:6, vertical:2), decoration:BoxDecoration(color:Colors.white24, borderRadius:BorderRadius.circular(4)), child:Text('Paid partnership', style:TextStyle(fontSize:11))),
SizedBox(height:6), Row(children:[Icon(Icons.music_note, size:14), SizedBox(width:4), Expanded(child:Text('Contains: SUNSHINE - H...', style:TextStyle(fontSize:13), overflow:TextOverflow.ellipsis))]),
])),
]));}
}
class UploadPage extends StatelessWidget{ @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(backgroundColor:Colors.black, title:Text('Post Video')), body:Padding(padding:EdgeInsets.all(16), child:Column(children:[Container(height:220, width:double.infinity, decoration:BoxDecoration(color:Colors.grey[900], borderRadius:BorderRadius.circular(12)), child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[Icon(Icons.video_library, size:60, color:Colors.white54), SizedBox(height:10), ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.red), onPressed:(){}, child:Text('Chagua Video'))])), SizedBox(height:16), TextField(maxLines:3, decoration:InputDecoration(hintText:'Andika caption... #pagi', border:OutlineInputBorder(borderRadius:BorderRadius.circular(12)))), SizedBox(height:16), SizedBox(width:double.infinity, child:ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.red), onPressed:(){}, child:Text('POST', style:TextStyle(fontSize:18, fontWeight:FontWeight.bold))))]))); }
class ProfilePage extends StatelessWidget{ @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(backgroundColor:Colors.black, title:Text('Pagi Pagi'), centerTitle:true, actions:[IconButton(icon:Icon(Icons.menu), onPressed:()=>Navigator.push(c, MaterialPageRoute(builder:(_)=>SettingsPage())))]), body:Column(children:[SizedBox(height:16), CircleAvatar(radius:45, backgroundColor:Colors.purple, child:Text('P', style:TextStyle(fontSize:40))), SizedBox(height:8), Text('@pagi_tz', style:TextStyle(fontWeight:FontWeight.bold, fontSize:18)), Text('Karibu Pagi! 🔥 Mwanza'), SizedBox(height:10), Row(mainAxisAlignment:MainAxisAlignment.center, children:[Text('120 Following   '), Text('1.2K Followers   '), Text('55.9K Likes')]), SizedBox(height:12), Row(mainAxisAlignment:MainAxisAlignment.center, children:[ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.red), onPressed:(){}, child:Text('Edit Profile')), SizedBox(width:10), ElevatedButton(onPressed:(){}, child:Text('Share Profile'))]), SizedBox(height:16), Expanded(child:GridView.builder(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:3, crossAxisSpacing:2, mainAxisSpacing:2), itemCount:6, itemBuilder:(c,i)=>Container(color:Colors.grey[900], child:Center(child:Icon(Icons.play_arrow, size:40)))))])); }
class SettingsPage extends StatefulWidget{ @override _S createState()=>_S(); }
class _S extends State<SettingsPage>{ bool priv=false; bool notif=true; @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(backgroundColor:Colors.black, title:Text('Settings')), body:ListView(children:[ListTile(leading:Icon(Icons.person), title:Text('Edit Profile')), SwitchListTile(secondary:Icon(Icons.lock), title:Text('Akaunti ya Siri'), value:priv, onChanged:(v)=>setState(()=>priv=v)), SwitchListTile(secondary:Icon(Icons.notifications), title:Text('Notifications'), value:notif, onChanged:(v)=>setState(()=>notif=v)), ListTile(leading:Icon(Icons.language), title:Text('Lugha'), subtitle:Text('Kiswahili')), ListTile(leading:Icon(Icons.info), title:Text('Kuhusu Pagi'), subtitle:Text('Version 1.0.0')), Padding(padding:EdgeInsets.all(16), child:ElevatedButton(style:ElevatedButton.styleFrom(backgroundColor:Colors.red), onPressed:(){}, child:Text('Log Out')))])); }
