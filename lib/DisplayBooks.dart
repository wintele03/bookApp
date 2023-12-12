import 'dart:core';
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Book Details', style: TextStyle(color: Colors.blue)),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(8.0),
        itemCount: DisplayBooks.length,
        itemBuilder: (BuildContext context, int i) {
          return Card (
            color: Colors.white,
            child: Column (
              children: <Widget>[
                ListTile(
                  title: Text(DisplayBooks[i].title, style:TextStyle (
                    color: Colors.blue
                  ),),
                  subtitle: Text(DisplayBooks[i].author, style: TextStyle (
                    color: Colors.blue
                  ),),
                  ),
                SizedBox (height: 15),
                SizedBox (
                  width: 250,
                  height: 60,
                  child: ElevatedButton (
                    style: ElevatedButton.styleFrom (
                    shape: RoundedRectangleBorder (
                      borderRadius: BorderRadius.circular(25.0)
                    ),
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                  child: Text('More Details', style: TextStyle(
                    color: Colors.blue,
                  ),),
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                    return MoreDetails(DisplayBooks[i]);
                    }));
                  },
                ),
                ),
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
}

}


