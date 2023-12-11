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
        assetPath: "assets/LofiMusic.mp3",
        title: "Lofi Study Music"
      ),
      AudioTrack(
        assetPath: "assets/CozyWinterLofi.mp3",
        title: "Cozy Winter Lofi Music"
      ),
      AudioTrack(
          assetPath: "assets/NightStudyMix.mp3",
          title: "Night Study Music"
      ),
      AudioTrack(
          assetPath: "assets/GamerMusic.mp3",
          title: "Video Game Study Music"
      )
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
      appBar: AppBar(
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

class AudioTrack {
  late String assetPath;
  late String title;
  late Uint8List? audioBytes;
  late int currentPos = 0;
  late int maxDuration = 600;
  late bool isPlaying = false;

  AudioTrack({
    required this.assetPath,
    required this.title,
  });
}
