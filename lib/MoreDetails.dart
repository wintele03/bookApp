import 'dart:core';
import 'package:bookapp/Colors.dart';
import 'package:flutter/material.dart';
import 'Book.dart';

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
            backgroundColor:appColors.darkCream,
            appBar: AppBar (
              title:
              Text('More Details',
                style: TextStyle(color: appColors.Cream,
                    fontSize: 24,
                    fontWeight: FontWeight.bold
                ),),
              backgroundColor: appColors.Orange,
              centerTitle: true,
            ),
      body: Center (
        child: Column (
          children: <Widget>[
            Container (
              margin: EdgeInsets.all(18),
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
                Text ('Title: ' + widget.moreDetails.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: appColors.Lavender,
                fontSize: 25,
                fontWeight: FontWeight.bold,

              ),),
              ),
            Container (
              padding: EdgeInsets.only(top: 1.0, bottom: 20.0),
              child:
              Text ('Author: ' + widget.moreDetails.author,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: appColors.Lavender
                      ),),
            ),
            Container (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('Edition Number: ' + widget.moreDetails.edition.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                fontSize: 22,
                  color: appColors.Lavender
              ),),
            ),
            Container (

              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('ISBN13: ' + widget.moreDetails.ISBN13,
                textAlign: TextAlign.center,
                style: TextStyle(
                fontSize: 22,
                  color: appColors.Lavender
              ),),
            ),
            Container (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('ISBN10: ' + widget.moreDetails.ISBN10.toString(),
                textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 22,
                    color: appColors.Lavender
                  ),),
            ),
            Container (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('Review Rating: ' + widget.moreDetails.rating.toString(),
                textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 22,
                    color: appColors.Lavender
                ),),
            ),
            Container (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('Release Date: ' + getTime(widget.moreDetails.release),
                textAlign: TextAlign.center,
              style: TextStyle(
              fontSize: 22,
                color: appColors.Lavender
              ),),
            ),
            Container (
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child:
              Text ('Price: \$' + widget.moreDetails.price.toString(),
                textAlign: TextAlign.center,
              style: TextStyle(
              fontSize: 22,
              color: appColors.Lavender
              ),),
            ),
            Container (
              width: 350,
              height: 150,
              padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
              child: Text (
                textAlign: TextAlign.center,
                  'Description: ' + widget.moreDetails.description.toString(),
                  style: TextStyle(
                  fontSize: 22,
                    color: appColors.Lavender
                  ),),
            ),
          ],
        )
        ),
      );
          }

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