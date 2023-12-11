import 'dart:core';
import 'package:bookapp/csvParser.dart';

import 'BookSearch.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Book.dart';
import 'BookFactory.dart';
import 'Colors.dart';
import 'DisplayBooks.dart';

class Home extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          primaryColor: Colors.green,
        ),
        home: Builder(
            builder: (context) =>
                Scaffold(
                    backgroundColor: appColors.Cream,
                    appBar: AppBar(
                      backgroundColor: appColors.darkCream,
                    ),
                    body: Center(
                        child: Column(
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.only(
                                    top: 50.0, bottom: 30.0),
                                child: Text("Book Search",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: appColors.darkBlue),
                                  textScaleFactor: 4,)
                                ,),
                              SizedBox(
                                width: 250,
                                height: 60,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              25.0)
                                      ),
                                      backgroundColor: appColors.Red
                                  ),
                                  icon: Icon(Icons.search,
                                      color: appColors.deepBlue),
                                  label: Text('Book Search', style:
                                  TextStyle(
                                      color: appColors.deepBlue
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (
                                            BuildContext context) {
                                         return BookSearch();
                                        }));
                                  },
                                ),
                              ),
                              SizedBox(height: 15),
                              SizedBox(
                                width: 250,
                                height: 60,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25.0)
                                    ),
                                    backgroundColor: appColors.Blue,
                                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                                  ),
                                  icon: Icon(Icons.assignment_add, color: appColors.deepBlue),
                                  label: Text('Book Details', style:
                                  TextStyle(
                                      color: appColors.deepBlue
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return DisplayBooks();
                                        }));
                                  },
                                ),
                              ),

                            ]
                        )
                    )
                )
        )
    );
  }
// List<Book> getBooks(){
//   return BookFactory().makeBookList(parseCSVData());
// }
}
