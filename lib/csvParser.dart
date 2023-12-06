import 'dart:io';
List<List<String>> csvData = [];

String readInCSVFile() {
    final File file = File('assets/Amazon Books Data.csv');
    return file.readAsStringSync();
}

List<List<String>> parseCSVData() {
    String csvContent = readInCSVFile();
    List<String> lines = csvContent.split('\n');

    for (String line in lines) {
        List<String> row = line.split(',');
        csvData.add(row);
    }

    return csvData;
}


