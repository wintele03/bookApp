import 'dart:core';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';
import 'BookFactory.dart';

class BookSearch extends StatefulWidget {
  List<Book> bookList;
  BookSearch(this.bookList);

  @override
  _BookSearchState createState() => _BookSearchState(bookList);
}


class _BookSearchState extends State<BookSearch> {
  _BookSearchState(this.BookList);
  List<Book> BookList;
  @override
  Widget build(BuildContext context){

    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Upcoming Deadlines: ',style: TextStyle(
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

}