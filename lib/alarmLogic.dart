import 'package:shared_preferences/shared_preferences.dart';

class AlarmLogic {
  static List<String> getAlarms() {
    SharedPreferences preferences;
    List<String> alarms;

    // Retrieve alarms from SharedPreferences
    // If no alarms are found, return an empty list
    try {
      preferences = SharedPreferences.getInstance() as SharedPreferences;
      alarms = preferences.getStringList('alarms') ?? [];
    } catch (e) {
      alarms = [];
    }

    return alarms;
  }

  static Future<void> addAlarm(int hour, int minutes) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    List<String> alarmStrings = preferences.getStringList('alarms') ?? [];
    alarmStrings.add('$hour:$minutes');

    await preferences.setStringList('alarms', alarmStrings);
  }
}
