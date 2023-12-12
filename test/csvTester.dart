import 'package:bookapp/csvParser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("ensure data has been loaded", () async{
    final csvData = await parseCSVData();
    assert(csvData.isNotEmpty == true);
  });

  test("Display first book in list", () async{
    final csvData = await parseCSVData();
    assert(csvData[2][0] == "Cracking the Coding Interview");
    assert(csvData[2][1] == "189 Programming Questions and Solutions");
    assert(csvData[2][2] == "Gayle Laakmann McDowell");
    assert(csvData[2][3] == "984782869");
    assert(csvData[2][4] == "978-0984782857");
    assert(csvData[2][5] == "2015-07-01");
    assert(csvData[2][6] == "6");
    assert(csvData[2][7] == "Yes");
    assert(csvData[2][8] == "No");
    assert(csvData[2][9] == "4.7");
    assert(csvData[2][10] == "8334");
    assert(csvData[2][11] == "\$33.21");
  });
}