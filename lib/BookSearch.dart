import 'dart:core';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';
import 'BookFactory.dart';
import 'csvParser.dart';
class BookSearch extends StatefulWidget {


  @override
   _BookSearchState createState() => _BookSearchState();
}


class _BookSearchState extends State<BookSearch> {
  List<Book> BookList = [];

  @override
  void initState() {
    getBooks();
  }
  @override
  Widget build(BuildContext context){

    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Search by ISBN: ',style: TextStyle(
              color: appColors.Cream
          ),
          ),
        ),
        body:
        ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: BookList.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(

                            tileColor: appColors.Cream,
                            title: Text(BookList[index].title, style: TextStyle(
                                color: appColors.darkOrange
                            ),),
                            subtitle: Text(BookList[index].author, style: TextStyle(
                                color: appColors.darkOrange
                            ),),





                        ),
                      ]
                  )
              );
            }
        )

    );

  }
  void getBooks() async {
    BookList.clear();
    BookList.addAll( BookFactory().makeBookList(await parseCSVData()));

setState(() {

});
  }
}