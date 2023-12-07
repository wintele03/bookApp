import 'dart:io';

import 'package:flutter/services.dart';


List<List<String>> csvData = [];

// String readInCSVFile() {
//     final File file =
//     return file.readAsStringSync();
// }

Future<List<List<String>>> parseCSVData() async {
    String csvContent = await rootBundle.loadString("assets/Amazon Books Data.csv");
    List<String> lines = csvContent.split('\n');

    for (String line in lines) {
        List<String> row = line.split(',');
        csvData.add(row);
    }

    return csvData;
}


