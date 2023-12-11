import 'dart:core';
import 'package:bookapp/Colors.dart';
import 'package:flutter/material.dart';
import 'Book.dart';
import 'BookFactory.dart';
import 'DisplayBooks.dart';
import 'csvParser.dart';

class MoreDetails extends StatefulWidget {
  const MoreDetails(this.moreDetails);
  final Book moreDetails;

  @override
  _MoreDetailsState createState() => _MoreDetailsState();

}

class _MoreDetailsState extends State<MoreDetails> {

  int i = 0;
  List<Book> Details = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold (
            backgroundColor:appColors.Cream,
            appBar: AppBar (
              title: Text('Book Details', style: TextStyle(color: appColors.Cream)),
              backgroundColor: appColors.Orange,
              centerTitle: true,
            ),
      body: Center (
        child: Column (
          children: <Widget>[
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                widget.moreDetails.title,
                style: TextStyle(
                  color: appColors.Lavender
                ),
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.author
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.edition.toString()
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.ISBN13
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.ISBN10.toString()
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.rating.toString()
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  getTime(widget.moreDetails.release)
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  widget.moreDetails.price.toString()
              ),
            ),
            Padding (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                  softWrap: true,
                  widget.moreDetails.description
              ),
            ),
          ],
        )
        ),
      );
          }

    /*void getBooks() async {
    Details.clear();
    Details.addAll( BookFactory().makeBookList(await parseCSVData()));

    setState(() {

    });
    }*/

String getTime (DateTime time) {
  String output = "";
  output += time.month.toString()
  + " / "
  + time.day.toString()
      + " / "
  + time.year.toString();
  return output;
}

}