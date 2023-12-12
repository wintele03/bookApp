import 'dart:core';
import 'package:bookapp/MoreDetails.dart';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';
import 'BookFactory.dart';

class SearchList extends StatefulWidget {
List<Book> search;
SearchList(this.search);

  @override
  _SearchListState createState() => _SearchListState();
}


class _SearchListState extends State<SearchList> {
  @override
  Widget build(BuildContext context){

    return Scaffold(
        backgroundColor: appColors.black,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Search Results: ',style: TextStyle(
              color: appColors.Cream
          ),
          ),
        ),
        body: widget.search.isEmpty
        ? const Center(child: Text("No results were returned"))
        : ListView.builder(

            shrinkWrap: true,
            padding: EdgeInsets.all(8.0),
            itemCount: widget.search.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                  child: Column(
                      children: <Widget>[
                        ListTile(

                          tileColor: getColor(index),
                          title: Text(widget.search[index].title, style: TextStyle(
                              color: appColors.black
                          ),),
                          subtitle: Text(widget.search[index].author.toString(), style: TextStyle(
                              color: appColors.black
                          ),
                          ),
                          onTap: (){
                            Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (BuildContext context) {
                                      return MoreDetails(widget.search[index]);
                                    }));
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