import 'dart:typed_data';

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