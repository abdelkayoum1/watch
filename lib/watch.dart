import 'package:flutter/material.dart';
import 'package:watch/ids_.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Watch extends StatelessWidget {
  const Watch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Watch'),
        actions: [Icon(Icons.search), Icon(Icons.notifications)],
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                YoutubePlayer(
                  controller: YoutubePlayerController(
                    initialVideoId: list[index]['ids'],
                    flags: YoutubePlayerFlags(autoPlay: false),
                  ),
                ),
                Text(
                  list[index]['title'],
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
