import 'dart:core';
import 'package:bookapp/MoreDetails.dart';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';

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
        backgroundColor: appColors.black,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: const Text('Search Results: ',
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
                          tileColor: getColor(index),
                          title: Text(widget.books[index].title + " ",
                            style: const TextStyle(
                              color: appColors.black
                            ),
                          ),
                          subtitle: Text("Rating: " + widget.books[index].rating.toString(),
                            style: const TextStyle(
                              color: appColors.black
                            ),
                          ),
                          leading: Text("# " + widget.books[index].edition.toString(),
                            style: const TextStyle(
                              color: appColors.black
                            )
                          ),
                          trailing: Text("\$ " + widget.books[index].price.toString(),
                              style: const TextStyle(
                                  color: appColors.black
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
  Color getColor(int i){
    if(i%2 == 0){
      return appColors.Lavender;
    }
    return appColors.Orange;
  }
}