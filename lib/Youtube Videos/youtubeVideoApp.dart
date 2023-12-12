import 'package:bookapp/Youtube%20Videos/videoData.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:bookapp/Colors.dart';

class YoutubeVideoApp extends StatefulWidget {
  @override
  _YoutubeVideoApp createState() => _YoutubeVideoApp();
}

class _YoutubeVideoApp extends State<YoutubeVideoApp> {

  @override
  void initState() {
    super.initState();
    addVideos();
  }

  void addVideos() {
    allVideos.clear();
    YoutubePlayerController controller1 = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId("https://www.youtube.com/watch?v=-uleG_Vecis").toString(),
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
      ),
    );

    YoutubePlayerController controller2 = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId("https://www.youtube.com/watch?v=HN_X42iw518").toString(),
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
      ),
    );

    YoutubePlayerController controller3 = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId("https://www.youtube.com/watch?v=ALrxCV2Vuuo").toString(),
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
      ),
    );



      allVideos.add(
        VideoData(
          url: "",
          iconTrueOrFalse: false,
          controller: controller1,
          title: "100+ CS Concepts Explained",
        ),
      );
    allVideos.add(
      VideoData(
        url: "",
        iconTrueOrFalse: false,
        controller: controller2,
        title: "Pragmatic Programmer Audiobook",
      ),
    );
    allVideos.add(
      VideoData(
        url: "",
        iconTrueOrFalse: false,
        controller: controller3,
        title: "Pragmatic Programmer Review",
      ),
    );

    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Lavender,
      floatingActionButton: null,
      body: Builder(
          builder: (context) =>
            ListView.builder(
              itemCount: allVideos.length + 1,
              itemBuilder: (context, index) {
                if (index < allVideos.length) {
                  return buildVideoItem(index);
                }
                else
                  return Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: Text(
                        'End of videos', // Display a message when the list ends
                        style: TextStyle(fontSize: 18.0),
                      ),
                    ),
                  );
              },
            ),
      ),
    );
  }

  Widget buildVideoItem(int index) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width / 1.2,
        child: Column(
          children: <Widget> [
            Padding(
              padding: EdgeInsets.only(top: 10, bottom: 5),
              child: Text(
                allVideos[index].title,
                style: TextStyle(
                  fontSize: 16.0,
                  color: appColors.black,
                ),
              ),
            ),
            YoutubePlayer(
              controller: allVideos[index].controller,
              liveUIColor: Colors.amber,
            ),
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 2),
                  child: IconButton(
                    icon: Icon(
                      allVideos[index].iconTrueOrFalse ? Icons.thumb_up_alt : Icons.thumb_up_alt_outlined,
                      color: appColors.black,
                      size: 20.0,
                    ),
                    onPressed: () {
                      allVideos[index].iconTrueOrFalse = !allVideos[index].iconTrueOrFalse;
                      setState(() {
                        if (allVideos[index].iconTrueOrFalse == true) {
                          favoritesVideos.add(allVideos[index]);
                        }
                        else {
                          favoritesVideos.remove(allVideos[index]);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}