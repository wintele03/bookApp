import 'package:bookapp/Colors.dart';
import 'package:bookapp/Sound%20Page/audioTrack.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';

class SoundPage extends StatefulWidget {
  const SoundPage({Key? key}) : super(key: key);

  @override
  State<SoundPage> createState() => _SoundPage();
}

class _SoundPage extends State<SoundPage> {
  late AudioPlayer player;
  late List<AudioTrack> audioTracks; // List to hold multiple audio tracks

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    audioTracks = [
      AudioTrack(
        assetPath: "assets/Piano Audio.mp3",
        title: "Relaxing Piano Music"
      ),
      AudioTrack(
        assetPath: "assets/magic.mp3",
        title: "Lofi Song 1"
      ),
      AudioTrack(
        assetPath: "assets/TheDeli.mp3",
        title: "Lofi Song 2"
      ),
    ];

    for (var track in audioTracks) {
      loadAudio(track); // Load each audio track
    }
  }

  Future<void> loadAudio(AudioTrack track) async {
    ByteData bytes = await rootBundle.load(track.assetPath);
    track.audioBytes =
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);

    player.onDurationChanged.listen((Duration d) {
      track.maxDuration = d.inSeconds;
      setState(() {});
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.Lavender,
      appBar: AppBar(
        backgroundColor: appColors.Orange,
        title: Text("Study Music"),
      ),
      body: Center(
        child: Column(
          children: audioTracks.map((track) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      track.title,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      track.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    iconSize: 48.0,
                    onPressed: () {
                      playAudio(track);
                    },
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> playAudio(AudioTrack track) async {
    if (track.isPlaying) {
      await player.pause();
    } else {
      await player.playBytes(track.audioBytes!,
          position: Duration(seconds: track.currentPos));
    }
    setState(() {
      track.isPlaying = !track.isPlaying;
    });
  }
}
