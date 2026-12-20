import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(PagiApp());

class PagiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pagi',
      theme: ThemeData.dark(),
      home: PagiHome(),
    );
  }
}

class VideoItem {
  final String url;
  final String user;
  final String desc;
  final String music;
  final String avatarColor;
  VideoItem(this.url, this.user, this.desc, this.music, this.avatarColor);
}

final videos = [
  VideoItem('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4', '@pagi_official', 'Karibu Pagi! Video fupi kama TikTok 🔥 #pagi #tanzania', 'Original - Pagi', 'purple'),
  VideoItem('https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4', '@mwanza_boy', 'Mwanza yetu! ❤️ #mwanza #pagi', 'Sound - Mwanza', 'red'),
  VideoItem('https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4', '@daresalaam', 'Dar es Salaam vibes! 🌊 #dar', 'Sound - Dar', 'blue'),
  VideoItem('https://storage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4', '@arusha_girl', 'Arusha safi sana! 🏔️ #arusha', 'Sound - Arusha', 'green'),
];

class PagiHome extends StatefulWidget {
  @override
  _PagiHomeState createState() => _PagiHomeState();
}

class _PagiHomeState extends State<PagiHome> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      body: _index == 0 ? VideoFeed() : _index == 2 ? UploadPage() : _index == 4 ? ProfilePage() : Center(child: Text(_index == 1 ? 'Discover - Tafuta Video' : 'Inbox - Ujumbe', style: TextStyle(color: Colors.white, fontSize: 20))),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Discover'),
          BottomNavigationBarItem(icon: Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(6)), child: Icon(Icons.add, color: Colors.black, size: 28)), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.inbox), label: 'Inbox'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
        ],
      ),
    );
  }
}

class VideoFeed extends StatefulWidget {
  @override
  _VideoFeedState createState() => _VideoFeedState();
}

class _VideoFeedState extends State<VideoFeed> {
  late PageController _pc;
  @override
  void initState() { super.initState(); _pc = PageController(); }
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      controller: _pc,
      itemCount: videos.length,
      itemBuilder: (c, i) => VideoCard(v: videos[i]),
    );
  }
}

class VideoCard extends StatefulWidget {
  final VideoItem v;
  VideoCard({required this.v});
  @override
  _VideoCardState createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> with SingleTickerProviderStateMixin {
  VideoPlayerController? _c;
  bool liked = false;
  bool isFollowing = false;
  int likes = 1250;
  bool showComment = false;
  bool showHeart = false;
  final _commentCtrl = TextEditingController();
  List<String> comments = ['Safi sana! 🔥', 'Pagi ni moto! ❤️'];

  @override
  void initState() {
    super.initState();
    _c = VideoPlayerController.networkUrl(Uri.parse(widget.v.url))
      ..initialize().then((_) { setState(() {}); _c!.setLooping(true); _c!.play(); });
  }
  @override
  void dispose() { _c?.dispose(); super.dispose(); }

  void _doubleTapLike() {
    setState(() { if (!liked) { liked = true; likes++; } showHeart = true; });
    Future.delayed(Duration(milliseconds: 800), () { if (mounted) setState(() => showHeart = false); });
  }

  Color _getColor() {
    if (widget.v.avatarColor == 'red') return Colors.red;
    if (widget.v.avatarColor == 'blue') return Colors.blue;
    if (widget.v.avatarColor == 'green') return Colors.green;
    return Colors.purple;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: _doubleTapLike,
      onTap: () { if (_c!.value.isPlaying) _c!.pause(); else _c!.play(); },
      child: Stack(
        children: [
          Container(color: Colors.black, child: _c != null && _c!.value.isInitialized ? SizedBox.expand(child: FittedBox(fit: BoxFit.cover, child: SizedBox(width: _c!.value.size.width, height: _c!.value.size.height, child: VideoPlayer(_c!)))) : Center(child: CircularProgressIndicator(color: Colors.white))),
          // TOP BAR KAMA TIKTOK
          Positioned(top: 50, left: 0, right: 0, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Following', style: TextStyle(color: Colors.grey, fontSize: 16)),
            SizedBox(width: 8), Container(width: 1, height: 14, color: Colors.grey),
            SizedBox(width: 8), Text('For You', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
          ])),
          // HEART KUBWA KATIKATI - DOUBLE TAP
          if (showHeart) Center(child: Icon(Icons.favorite, color: Colors.white.withOpacity(0.9), size: 110)),
          // MAELEZO CHINI KUSHOTO
          Positioned(left: 12, bottom: 90, right: 90, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.v.user, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
            SizedBox(height: 8),
            Text(widget.v.desc, style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            Row(children: [Icon(Icons.music_note, color: Colors.white, size: 16), SizedBox(width: 6), Expanded(child: Text(widget.v.music, style: TextStyle(color: Colors.white), overflow: TextOverflow.ellipsis))]),
          ])),
          // BUTTONS KULIA KAMA TIKTOK
          Positioned(right: 10, bottom: 90, child: Column(children: [
            Stack(clipBehavior: Clip.none, children: [
              CircleAvatar(radius: 26, backgroundColor: _getColor(), child: Text(widget.v.user[1].toUpperCase(), style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold))),
              Positioned(bottom: -8, left: 0, right: 0, child: GestureDetector(onTap: () => setState(() => isFollowing = !isFollowing), child: Center(child: Container(width: 22, height: 22, decoration: BoxDecoration(color: isFollowing ? Colors.white : Colors.red, shape: BoxShape.circle), child: Icon(isFollowing ? Icons.check : Icons.add, color: isFollowing ? Colors.red : Colors.white, size: 16))))),
            ]),
            SizedBox(height: 20),
            GestureDetector(onTap: () => setState(() { liked = !liked; likes += liked ? 1 : -1; }), child: Column(children: [Icon(Icons.favorite, color: liked ? Colors.red : Colors.white, size: 32), Text('$likes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
            SizedBox(height: 16),
            GestureDetector(onTap: () => setState(() => showComment = true), child: Column(children: [Icon(Icons.comment, color: Colors.white, size: 32), Text('${comments.length}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
            SizedBox(height: 16),
            Column(children: [Icon(Icons.share, color: Colors.white, size: 32), Text('Share', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))]),
            SizedBox(height: 16),
            // DISC INAYOZUNGUKA KAMA TIKTOK
            Container(width: 42, height: 42, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 6), color: Colors.black), child: Icon(Icons.music_note, color: Colors.white, size: 18)),
          ])),
          if (showComment) Positioned(left: 0, right: 0, bottom: 0, height: 380, child: Container(decoration: BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.vertical(top: Radius.circular(16))), child: Column(children: [
            Padding(padding: EdgeInsets.all(12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Comments (${comments.length})', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), GestureDetector(onTap: () => setState(() => showComment = false), child: Icon(Icons.close, color: Colors.white))])),
            Expanded(child: ListView(children: comments.map((cm) => ListTile(leading: CircleAvatar(backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)), title: Text(cm, style: TextStyle(color: Colors.white)))).toList())),
            Padding(padding: EdgeInsets.all(8), child: Row(children: [Expanded(child: TextField(controller: _commentCtrl, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Andika comment...', hintStyle: TextStyle(color: Colors.grey), filled: true, fillColor: Colors.black26, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))))), IconButton(icon: Icon(Icons.send, color: Colors.red), onPressed: () { if (_commentCtrl.text.isNotEmpty) setState(() { comments.add(_commentCtrl.text); _commentCtrl.clear(); }); })])),
          ]))),
        ],
      ),
    );
  }
}

class UploadPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.video_call, size: 80, color: Colors.white),
      SizedBox(height: 16),
      Text('Upload Video Yako', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
      SizedBox(height: 12),
      Text('Chagua video kutoka simu yako', style: TextStyle(color: Colors.grey)),
      SizedBox(height: 20),
      ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red), onPressed: () {}, child: Text('Chagua Video', style: TextStyle(color: Colors.white))),
    ]));
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(height: 60),
      CircleAvatar(radius: 45, backgroundColor: Colors.purple, child: Text('P', style: TextStyle(fontSize: 40, color: Colors.white))),
      SizedBox(height: 12),
      Text('@pagi_official', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('120 Following  ', style: TextStyle(color: Colors.white)), Text('12.5K Followers  ', style: TextStyle(color: Colors.white)), Text('340 Likes', style: TextStyle(color: Colors.white))]),
      SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red), onPressed: () {}, child: Text('Edit Profile', style: TextStyle(color: Colors.white))),
        SizedBox(width: 10),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[800]), onPressed: () {}, child: Text('Share Profile', style: TextStyle(color: Colors.white))),
      ]),
      SizedBox(height: 20),
      Expanded(child: GridView.count(crossAxisCount: 3, children: List.generate(6, (i) => Container(margin: EdgeInsets.all(2), color: Colors.grey[800], child: Icon(Icons.play_arrow, color: Colors.white))))),
    ]);
  }
}
