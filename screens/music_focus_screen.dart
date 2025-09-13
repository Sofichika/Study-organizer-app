import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MusicFocusScreen extends StatelessWidget {
  final Uri spotifyLink = Uri.parse("https://open.spotify.com/");
  final Uri calmMusicLink = Uri.parse(
    "https://www.youtube.com/results?search_query=calm+music",
  );
  final Uri excitingMusicLink = Uri.parse(
    "https://www.youtube.com/results?search_query=exciting+study+music",
  );

  Future<void> _openLink(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw "Could not launch $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Focus Music"), backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              "Choose your music to stay focused",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () => _openLink(spotifyLink),
              child: Text("Open Spotify"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () => _openLink(calmMusicLink),
              child: Text("Play Calm Music"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => _openLink(excitingMusicLink),
              child: Text("Play Exciting Music"),
            ),
          ],
        ),
      ),
    );
  }
}
