import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
void main() => runApp(PagiApp());
class PagiApp extends StatelessWidget {
  @override Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black), home: HomePage());
  }
}
class VideoData {
  final String url; final String user; final String caption; final String likes; final String comments; final String saves; final String shares; final String music;
  VideoData({required this.url, required this.user, required this.caption, required this.likes, required this.comments, required this.saves, required this.shares, required this.music});
}
List<VideoData> feed = [
  VideoData(url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4', user: 'Linda12', caption: 'Free Wallpaper Tutorial 🔥 Open the "SSME" app...more', likes: '55.9K', comments: '1,382', saves: '10.6K', shares: '39.3K', music: 'Contains: SUNSHINE - H...'),
  VideoData(url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4', user: 'pagi_tz', caption: 'Karibu Pagi! 🔥 #pagi #tanzania', likes: '125K', comments: '2,431', saves: '8.2K', shares: '12.1K', music: 'Original sound - pagi_tz'),
  VideoData(url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4', user: 'mwanza_boy', caption: 'Mwanza ni 🔥🔥 #mwanza', likes: '89.2K', comments: '984', saves: '5.4K', shares: '7.8K', music: 'Contains: Amapiano - DJ'),
class HomePage extends StatefulWidget { @override _HomePageState createState() => _HomePageState(); }
class _HomePageState extends State<HomePage> {
  int _index = 0;
  @override Widget build(BuildContext context) {
    return Scaffold(
      body: _index == 0 ? TikTokFeed() : Center(child: Text(['Home','Friends','Post','Inbox','Profile'][_index], style: TextStyle(fontSize: 30, color: Colors.white))),
      bottomNavigationBar: BottomNavigationBar(backgroundColor: Colors.black, selectedItemColor: Colors.white, unselectedItemColor: Colors.grey, currentIndex: _index, onTap: (i) => setState(() => _index = i), type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Friends'),
          BottomNavigationBarItem(icon: Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)), child: Icon(Icons.add, color: Colors.black, size: 28)), label: ''),
          BottomNavigationBarItem(icon: Stack(children: [Icon(Icons.chat_bubble), Positioned(right: 0, top: 0, child: CircleAvatar(radius: 8, backgroundColor: Colors.red, child: Text('6', style: TextStyle(fontSize: 9)))]), label: 'Inbox'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
class TikTokFeed extends StatelessWidget { @override Widget build(BuildContext context) { return PageView.builder(scrollDirection: Axis.vertical, itemCount: feed.length, itemBuilder: (c, i) => VideoItem(data: feed[i])); } }
class VideoItem extends StatefulWidget { final VideoData data; VideoItem({required this.data}); @override _VideoItemState createState() => _VideoItemState(); }
class _VideoItemState extends State<VideoItem> {
  late VideoPlayerController _c; bool liked = false; bool saved = false; bool showHeart = false; bool following = false;
  @override void initState() { super.initState(); _c = VideoPlayerController.networkUrl(Uri.parse(widget.data.url))..initialize().then((_) { setState(() {}); _c.setLooping(true); _c.play(); }); }
  @override void dispose() { _c.dispose(); super.dispose(); }
  void _doubleTap() { if (!liked) setState(() => liked = true); setState(() => showHeart = true); Future.delayed(Duration(milliseconds: 800), () { if (mounted) setState(() => showHeart = false); }); }
  void _openComments() {
    showModalBottomSheet(context: context, backgroundColor: Color(0xFF1A1A1A), isScrollControlled: true, shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))), builder: (c) => Container(height: MediaQuery.of(context).size.height * 0.65, padding: EdgeInsets.all(12), child: Column(children: [
      Text('Comments  ${widget.data.comments}', style: TextStyle(fontWeight: FontWeight.bold)), Divider(color: Colors.grey),
      Expanded(child: ListView(children: [_commentTile('pagi_fan', 'Hii ni kali sana 🔥🔥', '2h'), _commentTile('mwanza_girl', 'Nimeipenda sana hii!', '1h'), _commentTile('Linda12', 'Asante sana ❤️', '30m')])),
      Row(children: [CircleAvatar(radius: 16, backgroundColor: Colors.grey, child: Icon(Icons.person, size: 18)), SizedBox(width: 8), Expanded(child: TextField(decoration: InputDecoration(hintText: 'Add comment...', hintStyle: TextStyle(color: Colors.grey), filled: true, fillColor: Colors.black26, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none)))), Icon(Icons.send, color: Colors.red)],
    ])));
  }
  Widget _commentTile(String u, String t, String time) => ListTile(leading: CircleAvatar(backgroundColor: Colors.purple, child: Text(u[0].toUpperCase())), title: Text(u, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), subtitle: Text(t), trailing: Text(time, style: TextStyle(color: Colors.grey, fontSize: 12)));
  Widget _action(IconData icon, String count, {bool active = false, Color? color, VoidCallback? onTap}) {
    return GestureDetector(onTap: onTap, child: Column(children: [Icon(icon, size: 32, color: active ? (color ?? Colors.red) : Colors.white), SizedBox(height: 4), Text(count, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)), SizedBox(height: 16)]));
  }  @override Widget build(BuildContext context) {
    return GestureDetector(onDoubleTap: _doubleTap, onTap: () { setState(() { _c.value.isPlaying ? _c.pause() : _c.play(); }); },
      child: Stack(children: [
        Container(color: Colors.black, child: Center(child: _c.value.isInitialized ? SizedBox.expand(child: FittedBox(fit: BoxFit.cover, child: SizedBox(width: _c.value.size.width, height: _c.value.size.height, child: VideoPlayer(_c)))) : CircularProgressIndicator(color: Colors.white))),
        Positioned(top: 40, left: 0, right: 0, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('STEM', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)), SizedBox(width: 16), Text('Community', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)), SizedBox(width: 16), Text('Following', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)), SizedBox(width: 16), Text('For You', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17))])),
        Positioned(top: 40, right: 12, child: Icon(Icons.search, size: 28)),
        if (showHeart) Center(child: Icon(Icons.favorite, size: 110, color: Colors.white.withOpacity(0.9))),
        Positioned(bottom: 90, right: 10, child: Column(children: [
          Stack(clipBehavior: Clip.none, children: [CircleAvatar(radius: 24, backgroundColor: Colors.primaries[widget.data.user.length % 18], child: Text(widget.data.user[0].toUpperCase(), style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))), Positioned(bottom: -8, left: 14, child: GestureDetector(onTap: () => setState(() => following = !following), child: CircleAvatar(radius: 10, backgroundColor: following ? Colors.white : Colors.red, child: Icon(following ? Icons.check : Icons.add, size: 14, color: following ? Colors.red : Colors.white))))]),
          SizedBox(height: 22),
          _action(liked ? Icons.favorite : Icons.favorite_border, widget.data.likes, active: liked, color: Colors.red, onTap: () => setState(() => liked = !liked)),
          _action(Icons.chat_bubble, widget.data.comments, onTap: _openComments),
          _action(saved ? Icons.bookmark : Icons.bookmark_border, widget.data.saves, active: saved, color: Colors.yellow, onTap: () => setState(() => saved = !saved)),
          _action(Icons.reply, widget.data.shares, onTap: () {}),
          CircleAvatar(radius: 20, backgroundColor: Colors.black, child: Icon(Icons.music_note, size: 18)),
        ])),
        Positioned(bottom: 10, left: 10, right: 80, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(4)), child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.repeat, size: 14), SizedBox(width: 4), Text('Repost to followers', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))])),
          SizedBox(height: 8), Text(widget.data.user, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), SizedBox(height: 6),
          Text(widget.data.caption, maxLines: 2, overflow: TextOverflow.ellipsis), SizedBox(height: 6),
          Row(children: [Icon(Icons.music_note, size: 14), SizedBox(width: 4), Expanded(child: Text(widget.data.music, style: TextStyle(fontSize: 13), overflow: TextOverflow.ellipsis))]),
        ])),
      ]),
    );
  }
}
