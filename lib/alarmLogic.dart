import 'package:shared_preferences/shared_preferences.dart';

class AlarmLogic {
  static const String alarmsKey = 'alarms';

  static Future<List<String>> getAlarms() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> alarmList = prefs.getStringList(alarmsKey) ?? [];
    return alarmList;
  }

  static Future<void> addAlarm(int hour, int minutes) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String alarm = '$hour:$minutes';
    List<String> alarmList = prefs.getStringList(alarmsKey) ?? [];
    alarmList.add(alarm);
    await prefs.setStringList(alarmsKey, alarmList);
  }

  static Future<void> deleteAlarm(int index)async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> alarmList = prefs.getStringList(alarmsKey) ?? [];

    if (index >= 0 && index < alarmList.length) {
      alarmList.removeAt(index);
      await prefs.setStringList(alarmsKey, alarmList);
    }
  }
}
