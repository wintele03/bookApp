import 'dart:core';
import 'package:bookapp/MoreDetails.dart';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';
import 'BookFactory.dart';

class EditionsList extends StatefulWidget {
  List<Book> books;
  EditionsList(this.books);

  @override
  _EditionsListState createState() => _EditionsListState();
}


class _EditionsListState extends State<EditionsList> {
  @override
  Widget build(BuildContext context){

    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Search Results: ',
            style: TextStyle(
              color: appColors.Cream
            ),
          ),
        ),
        body: ListView.builder(

            shrinkWrap: true,
            padding: const EdgeInsets.all(8.0),
            itemCount: widget.books.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(
                          tileColor: appColors.Cream,
                          title: Text(widget.books[index].title + " " + widget.books[index].price.toString(),
                            style: const TextStyle(
                              color: appColors.darkOrange
                            ),
                          ),
                          subtitle: Text("Rating: " + widget.books[index].rating.toString(),
                            style: const TextStyle(
                              color: appColors.darkOrange
                            ),
                          ),
                          leading: Text("# " + widget.books[index].edition.toString(),
                            style: const TextStyle(
                              color: appColors.Orange
                            )
                          ),
                          trailing: Text("# " + widget.books[index].price.toString(),
                              style: const TextStyle(
                                  color: appColors.Orange
                              )
                          ),
                          onTap: (){
                            Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (BuildContext context) {
                                      return MoreDetails(widget.books[index]);
                                    })
                            );
                          },
                        ),
                      ]
                  )
              );
            }
        )

    );

  }
}