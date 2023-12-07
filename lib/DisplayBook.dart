import 'package:flutter/material.dart';
import 'package:bookapp/Book.dart';

class DisplayBook extends StatefulWidget {

  const DisplayBook(this.bookDisplay);
  final Book bookDisplay;

  @override
  DisplayBookState createState() => DisplayBookState();
}

class DisplayBookState extends State<DisplayBook> {
  @override
  Widget build(BuildContext context) {
    Book information = widget.bookDisplay;
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
        ),
    );
  }
}