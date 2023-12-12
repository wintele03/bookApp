import 'dart:core';
import 'package:bookapp/Colors.dart';
import 'package:bookapp/MoreDetails.dart';
import 'package:flutter/material.dart';
import 'Book.dart';
import 'BookFactory.dart';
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
      backgroundColor: appColors.black,
      appBar: AppBar(
        title:
        Text('Inventory',
          style: TextStyle(color: appColors.Cream,
        fontSize: 24,
        fontWeight: FontWeight.bold
        ),),
        backgroundColor: appColors.Orange,
        centerTitle: true,
      ),
      body: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(8.0),
        itemCount: DisplayBooks.length,
        itemBuilder: (BuildContext context, int i) {
          return Card (

            color: getColor(i),
            child: Column (
              children: <Widget>[
                ListTile(
                  title: Text(DisplayBooks[i].title,
                    textAlign: TextAlign.center,
                    style:TextStyle (
                    color: appColors.black,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),),
                  subtitle: Text(DisplayBooks[i].author,
                    textAlign: TextAlign.center,
                    style: TextStyle (
                    color: appColors.black,
                    fontSize: 18
                  ),),
                  ),
                SizedBox (
                  width: 125,
                  height: 50,
                  child: ElevatedButton (
                    style: ElevatedButton.styleFrom (
                    shape: RoundedRectangleBorder (
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    backgroundColor: appColors.black,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                  child: Text('More Details', style: TextStyle(
                    color: appColors.Orange,
                    fontSize: 15,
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
Color getColor(int i){
    if(i%2 == 0){
      return appColors.Lavender;
    }
    return appColors.Orange;
}
void getBooks() async {
    DisplayBooks.clear();
    DisplayBooks.addAll(BookFactory().makeBookList(await parseCSVData()));
    setState(() {

    });
}

}


