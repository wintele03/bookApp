import 'dart:core';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_alarm_clock/flutter_alarm_clock.dart';
import 'alarmLogic.dart';

class CreateNewAlarm extends StatefulWidget {
  @override
  _CreateNewAlarm createState() => _CreateNewAlarm();
}

class _CreateNewAlarm extends State<CreateNewAlarm> {
  TextEditingController hourController = TextEditingController();
  TextEditingController minuteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.black,
      appBar: AppBar(
        backgroundColor: appColors.Orange,
        title: const Text(
          'Information for new Alarm',
          style: TextStyle(color: appColors.Cream),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 100,
                ),
                Container(
                  height: 40,
                  width: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: appColors.Lavender,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Center(
                    child: TextField(
                      controller: hourController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  height: 40,
                  width: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: appColors.Lavender,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Center(
                    child: TextField(
                      controller: minuteController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(25),
              child: TextButton(
                child: const Text(
                  'Make New Alarm',
                  style: TextStyle(color: appColors.Orange),
                ),
                onPressed: () async {
                  int hour = int.parse(hourController.text);
                  int minutes = int.parse(minuteController.text);

                  await AlarmLogic.addAlarm(hour, minutes);

                  //FlutterAlarmClock.createAlarm(hour, minutes);
                  FlutterAlarmClock.createAlarm(hour: hour, minutes: minutes);

                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}