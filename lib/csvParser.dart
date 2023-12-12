import 'dart:io';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart';


List<List<String>> csvData = [];

// String readInCSVFile() {
//     final File file =
//     return file.readAsStringSync();
// }


Future<List<List<String>>> parseCSVData() async {
    String csvContent = await rootBundle.loadString("assets/Amazon Books Data.csv");
    List<List<String>> csvData= [];
    List<List<dynamic>> csvList = const CsvToListConverter().convert(csvContent);

    for (List<dynamic> book in csvList) {
        List<String> row = [];
        for(dynamic field in book) {

            row.add(field.toString());

        }
        csvData.add(row);
    }

    return csvData;
}


