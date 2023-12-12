import 'package:bookapp/Youtube%20Videos/videoData.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:bookapp/Colors.dart';

class YoutubeFavoritesTab extends StatefulWidget {
  @override
  _YoutubeFavoritesTab createState() => _YoutubeFavoritesTab();
}

class _YoutubeFavoritesTab extends State<YoutubeFavoritesTab> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Lavender,
      floatingActionButton: null,
      body: Builder(
          builder: (context) {
            return ListView.builder(
              itemCount: favoritesVideos.length + 1,
              itemBuilder: (context, index) {
                if (index < favoritesVideos.length) {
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
            );
          }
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
                favoritesVideos[index].title,
                style: TextStyle(
                  fontSize: 16.0,
                  color: appColors.black,
                ),
              ),
            ),
            YoutubePlayer(
              controller: favoritesVideos[index].controller,
              liveUIColor: Colors.amber,
            ),
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 2),
                  child: IconButton(
                    icon: Icon(
                      favoritesVideos[index].iconTrueOrFalse ? Icons.thumb_up_alt : Icons.thumb_up_alt_outlined,
                      color: appColors.black,
                      size: 20.0,
                    ),
                    onPressed: () {
                      favoritesVideos[index].iconTrueOrFalse = !favoritesVideos[index].iconTrueOrFalse;
                      setState(() {
                        if (favoritesVideos[index].iconTrueOrFalse == true) {
                          favoritesVideos.add(favoritesVideos[index]);
                        }
                        else {
                          favoritesVideos.remove(favoritesVideos[index]);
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