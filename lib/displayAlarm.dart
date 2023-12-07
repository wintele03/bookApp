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
          'All Available Alarms: ',
          style: TextStyle(color: appColors.Cream),
        ),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(8.0),
        itemCount: alarms.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: Column(
              children: <Widget>[
                ListTile(
                  tileColor: appColors.Cream,
                  trailing: IconButton(
                    icon: Icon(
                      Icons.delete,
                      color: appColors.darkBlue,
                    ),
                    onPressed: () {
                      // Handle delete action
                      // You can implement your logic here
                    },
                  ),
                  title: Text(
                    alarms[index],
                    style: TextStyle(color: appColors.deepBlue),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> getAlarms() async {
    alarms = AlarmLogic.getAlarms();
    setState(() {});
  }
}