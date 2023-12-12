import 'dart:core';
import 'package:bookapp/Colors.dart';
import 'package:bookapp/MoreDetails.dart';
import 'package:flutter/material.dart';
import 'Book.dart';
import 'BookFactory.dart';
import 'BookSearch.dart';
import 'csvParser.dart';

class DisplayBooks extends StatefulWidget {
  @override
  _DisplayBooksState createState() =>_DisplayBooksState();
}

class _DisplayBooksState extends State<DisplayBooks> {

  @override
  List<Book> DisplayBooks = [];

  @override
  void initState() {
    getBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      backgroundColor: appColors.darkCream,
      appBar: AppBar(
        title: Text('Book Details', style: TextStyle(color: appColors.Cream)),
        backgroundColor: appColors.Orange,
        centerTitle: true,
      ),
      body: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(8.0),
        itemCount: DisplayBooks.length,
        itemBuilder: (BuildContext context, int i) {
          return Card (
            color: appColors.black,
            child: Column (
              children: <Widget>[
                ListTile(
                  title: Text(DisplayBooks[i].title, style:TextStyle (
                    color: appColors.Orange
                  ),),
                  subtitle: Text(DisplayBooks[i].author, style: TextStyle (
                    color: appColors.Orange
                  ),),
                  ),
                SizedBox (
                  width: 250,
                  height: 60,
                  child: ElevatedButton (
                    style: ElevatedButton.styleFrom (
                    shape: RoundedRectangleBorder (
                      borderRadius: BorderRadius.circular(25.0)
                    ),
                    backgroundColor: appColors.Orange,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                  child: Text('More Details', style: TextStyle(
                    color: appColors.black,
                  ),),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return MoreDetails(DisplayBooks[i]);
                    }));
                  },
                ),
                ),
                SizedBox(
                  height: 15,
                )
              ],
            )
          );
        }
      )
    );
  }

void getBooks() async {
    DisplayBooks.clear();
    DisplayBooks.addAll(BookFactory().makeBookList(await parseCSVData()));
    setState(() {

    });
}

}


