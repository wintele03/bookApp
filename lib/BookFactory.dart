import 'dart:ffi';

import 'Book.dart';

class BookFactory{
  Book makeBook(String title, String description, String author, String ISBN10, String ISBN13, String release, String edition,
      String bestSeller, String topRated, String rating, String reviewCount, String price){
    bool best = bestSeller.toLowerCase() == "yes";
    bool top = topRated.toLowerCase() == "yes";
    int ISBN;
    double rate;
    int reviewNum;
    double cost;
    int editionNum;
    DateTime date;
    try {
      ISBN = int.parse(ISBN10);
    }
    catch(e){
      ISBN = 0;
    }
    try {
      rate = double.parse(rating);
    }
    catch(e) {
      rate = 0;
    }
    try {
      reviewNum = int.parse(reviewCount);
    }
    catch(e){
      reviewNum = 0;
    }
    try {
      cost = double.parse(price.substring(1));
    }
    catch(e){
      cost = 9999.99;
    }
    try {
      editionNum = int.parse(edition);
    }
    catch(e){
      editionNum = 1;
    }
    try{
      date = DateTime(int.parse(release.substring(0,4)),int.parse(release.substring(5,7)),int.parse(release.substring(8)));
    }
    catch(e){
      date = DateTime(1);
    }

    return Book(title, description, author, ISBN, ISBN13, date, editionNum, best, top, rate, reviewNum, cost);
  }
  List<Book> makeBookList(List<List<String>> input){
    String title;

    List<Book> bookList = [];
    for(int i = 1; i < 469; i++){

      bookList.add(makeBook(input[i][0], input[i][1], input[i][2], input[i][3], input[i][4], input[i][5], input[i][6], input[i][7], input[i][8], input[i][9], input[i][10], input[i][11]));
    }

    return bookList;
  }
}