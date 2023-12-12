import 'Colors.dart';
import 'package:flutter/material.dart';
import 'alarmLogic.dart';

class DisplayAlarms extends StatefulWidget {
  @override
  _DisplayAlarms createState() => _DisplayAlarms();
}

class _DisplayAlarms extends State<DisplayAlarms> {
  List<String> alarms = [];

  @override
  void initState() {
    super.initState();
    getAlarms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColors.darkCream,
      appBar: AppBar(
        backgroundColor: appColors.Blue,
        title: Text(
          'Available Alarms: ',
          style: TextStyle(color: appColors.Cream),
        ),
      ),
      body: alarms.isEmpty
          ? Center(child: Text('No alarms available'))
          : ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(8.0),
        itemCount: alarms.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              tileColor: appColors.Cream,
              title: Text(
                alarms[index],
                style: TextStyle(color: appColors.deepBlue),
              ),
              trailing: IconButton(
                icon:Icon(
                  Icons.delete,
                  color: appColors.deepBlue,
                ),
                onPressed: () {
                  deleteAlarm(index);
                }
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> getAlarms() async {
    List<String> fetchedAlarms = await AlarmLogic.getAlarms();
    print("Fetched Alarms: $fetchedAlarms");
    setState(() {
      alarms = fetchedAlarms;
      print("State updated. Alarms: $alarms");
    });
  }

  Future<void> deleteAlarm(int index) async {
    await AlarmLogic.deleteAlarm(index);
    getAlarms();
  }
}