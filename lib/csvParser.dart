import 'package:csv/csv.dart';
import 'package:flutter/services.dart';

List<List<String>> csvData = [];

Future<List<List<String>>> readInCSV() async {
    String result = await rootBundle.loadString(
        "assets/Amazon Books Data.csv",
    );
    List<List<String>> rows = const CsvToListConverter().convert(result);
    List<List<String>> stringRows = rows.map((row) => row.map((cell) => cell.toString()).toList()).toList();
    return stringRows;
}

Future<void> loadCSV() async {
    List<List<String>> csvDataLoadIn = await readInCSV();
    csvData = csvDataLoadIn;
}