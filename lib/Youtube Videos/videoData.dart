import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

late List<VideoData> allVideos = []; // List for all of the videos in the database
late List<VideoData> favoritesVideos = [ ]; // List that holds the videos the user liked
late TabController tabController;



class VideoData {
  late String url;
  late bool iconTrueOrFalse;
  late YoutubePlayerController controller;
  late String title;

  VideoData({required this.iconTrueOrFalse, required this.controller, required this.title, required this.url});
}

void getFavorites() {
  favoritesVideos.clear();
  for (int i = 0; i < allVideos.length; ++i) {
    if (allVideos[i].iconTrueOrFalse == true) {
      favoritesVideos.add(allVideos[i]);
    }
  }
}