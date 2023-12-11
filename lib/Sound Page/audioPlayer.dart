import 'package:flutter/material.dart';
import 'dart:ui';

class AudioPlayBar extends StatefulWidget {
  AudioPlayBar({
    Key? key,
    this.isPlaying = false,
    required this.onPlayStateChanged,
    required this.currentTime,
    required this.onSeekBarMoved,
    required this.totalTime,
  }) : super(key: key);

  bool isPlaying;
  final ValueChanged<bool> onPlayStateChanged;
  final Duration currentTime;
  final ValueChanged<Duration> onSeekBarMoved;
  final Duration totalTime;



  @override
  State<StatefulWidget> createState() => _AudioPlayBarState();

}

class _AudioPlayBarState extends State<AudioPlayBar> {
  double sliderValue = 0;
  bool userIsMovingSlider = false;
  String audioasset = "assets/Piano Audio.mp3";
  @override
  void initState() {
    super.initState();
    sliderValue = getSliderValue();
    userIsMovingSlider = false;
  }

  void playPausePressed() {
    if (widget.onPlayStateChanged != null) {
      widget.onPlayStateChanged(!widget.isPlaying);
      widget.isPlaying = !widget.isPlaying;
    }
  }

  IconButton playpausebutton() {
    return IconButton(
      icon: (widget.isPlaying) ? Icon(Icons.pause) : Icon(Icons.play_arrow),
      color: Color.fromARGB(255, 16, 16, 214),
      onPressed: () {
        playPausePressed();
      },
    );
  }
  Slider buildSlider(BuildContext context) {
    return Slider(
        value: sliderValue,
        inactiveColor: Theme.of(context).disabledColor,
        // 1
        onChangeStart: (value) {
          userIsMovingSlider = true;
        },
        // 2
        onChanged: (value) {
          setState(() {
            sliderValue = value;
          });
        },
        // 3
        onChangeEnd: (value) {
          userIsMovingSlider = false;
          if (widget.onSeekBarMoved != null) {
            final seconds = widget.totalTime.inSeconds * sliderValue;
            final currentTime = Duration(seconds: seconds.toInt());
            widget.onSeekBarMoved(currentTime);
          }
        });
  }

  double getSliderValue() {
    return widget.currentTime.inMilliseconds / widget.totalTime.inMilliseconds;
  }

  String getTimeString(double sliderValue) {
    final secondsAmount = widget.totalTime.inSeconds * sliderValue;
    final time = Duration(seconds: secondsAmount.toInt());

    String twoDigits(int n) {
      if (n >= 10) return "$n";
      return "0$n";
    }

    final minutes =
    twoDigits(time.inMinutes.remainder(Duration.minutesPerHour));
    final seconds = twoDigits(time.inSeconds.remainder(Duration.secondsPerMinute));

    final hours = widget.totalTime.inHours > 0 ? '${time.inHours}:' : '';
    return "$hours$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    if (!userIsMovingSlider) {
      sliderValue = getSliderValue();
    }
    return Container(
      child: Row(
        children: [
          playpausebutton(),
          Text(
            getTimeString(sliderValue),
            style: TextStyle(
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          Expanded(
            child: buildSlider(context),
          ),
          Text(
            getTimeString(1.0),
          ),
        ],
      ),
    );
  }
}