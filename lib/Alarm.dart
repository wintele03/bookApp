import 'dart:core';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'createAlarm.dart';
import 'displayAlarm.dart';

class AlarmApp extends StatefulWidget {
  @override
  _AlarmApp createState() => _AlarmApp();
}

class _AlarmApp extends State<AlarmApp> {
  @override
  Widget build(BuildContext context) {
    const title = 'All Alarms';

    return Scaffold(
      backgroundColor: appColors.Lavender,
      appBar: AppBar(
        backgroundColor: appColors.Orange,
        title: const Text(
          title,
          style: TextStyle(color: appColors.Cream),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: appColors.black,
              ),
              child: Text('Display Your Alarms', style: TextStyle(color: appColors.Orange),),
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (BuildContext context) {
                    return DisplayAlarms();
                  },
                ));
              },
            )
          ],
        ),
      ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: appColors.black,
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (BuildContext context) {
              return CreateNewAlarm();
            },
          ));
        },
        child: const Icon(
          Icons.add,
          color: appColors.Orange,
        ),
      ),
    );
  }
}