import 'package:bookapp/Sound%20Page/audioPlayer.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';


class SoundPage extends StatefulWidget {
  const SoundPage({Key? key}) : super(key: key);


  @override
  State<SoundPage> createState() => _SoundPage();
}

class _SoundPage extends State<SoundPage> {
  AudioPlayer player = AudioPlayer();
  String audioasset = "assets/Piano Audio.mp3";
  int currentpos = 0;
  int maxDuration = 600;
  late Uint8List audiobytes;
  bool isPlaying = false;

  @override
  void initState() {
    Future.delayed(Duration.zero, () async {
      ByteData bytes =
      await rootBundle.load("assets/Piano Audio.mp3"); //load audio from assets
      audiobytes =
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);
      // convert ByteData to Uint8List

      player.onDurationChanged.listen((Duration d) {
        // get the duration of audio
        maxDuration = d.inSeconds;
        setState(() {});
      });

      player.onAudioPositionChanged.listen((Duration p) {
        if (!isPlaying) {
          return;
        }
        currentpos = p.inSeconds;
        setState(() {});
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Piano Music"),
      ),
      body: Center(
        child: AudioPlayBar(
          onPlayStateChanged: (value) async {
            if (value) {
              await player.playBytes(audiobytes,
                  position: Duration(seconds: currentpos));
            }
            else {
              await player.pause();
            }
            isPlaying = !isPlaying;
            setState(() async {
            });
          },
          currentTime:
          Duration(minutes: 0, seconds: currentpos),
          onSeekBarMoved: (value) {},
          totalTime: Duration(minutes: 0, seconds: maxDuration),
          isPlaying: isPlaying,
        ),
      ),
    );
  }
}
