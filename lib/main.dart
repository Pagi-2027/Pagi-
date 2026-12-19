import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(PagiApp());

class PagiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pagi',
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  List<String> videos = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _index == 0 ? TikTokFeed(videos: videos) : _buildOther(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box, size: 32), label: 'Post'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv, color: Colors.red), label: 'LIVE'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildOther() {
    String title = ['Home', 'Discover', 'Post', 'LIVE', 'Profile'][_index];
    if (_index == 3) {
      return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.live_tv, color: Colors.red, size: 80),
        SizedBox(height: 10),
        Text('PAGI LIVE', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        Text('LIVE zinaanza hapa hivi karibuni!'),
        SizedBox(height: 20),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red), onPressed: () {}, child: Text('GO LIVE')),
      ]));
    }
    return Center(child: Text(title, style: TextStyle(fontSize: 30)));
  }
}

class TikTokFeed extends StatelessWidget {
  final List<String> videos;
  TikTokFeed({required this.videos});
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: videos.length,
      itemBuilder: (context, index) {
        return VideoItem(url: videos[index], username: '@pagi_user${index + 1}');
      },
    );
  }
}

class VideoItem extends StatefulWidget {
  final String url; final String username;
  VideoItem({required this.url, required this.username});
  @override
  _VideoItemState createState() => _VideoItemState();
}

class _VideoItemState extends State<VideoItem> {
  late VideoPlayerController _c;
  bool liked = false; int likes = 1250;
  @override
  void initState() {
    super.initState();
    _c = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) { setState(() {}); _c.setLooping(true); _c.play(); });
  }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Center(child: _c.value.isInitialized ? AspectRatio(aspectRatio: _c.value.aspectRatio, child: VideoPlayer(_c)) : CircularProgressIndicator(color: Colors.white)),
      Positioned(top: 50, left: 0, right: 0, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('Following', style: TextStyle(color: Colors.white70)),
        SizedBox(width: 20),
        Text('For You', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ])),
      Positioned(bottom: 20, left: 12, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(widget.username, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        SizedBox(height: 6),
        Text('Karibu Pagi! 🔥 #pagi #tanzania'),
      ])),
      Positioned(bottom: 20, right: 12, child: Column(children: [
        GestureDetector(onTap: () => setState(() { liked = !liked; likes += liked ? 1 : -1; }), child: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : Colors.white, size: 32)),
        Text('$likes'),
        SizedBox(height: 15),
        Icon(Icons.comment, size: 30), Text('234'),
        SizedBox(height: 15),
        Icon(Icons.share, size: 30), Text('Share'),
      ])),
    ]);
  }
}
