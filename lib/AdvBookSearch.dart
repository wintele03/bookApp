import 'dart:core';
import 'package:bookapp/SearchBooks.dart';
import 'package:flutter/cupertino.dart';
import 'package:bookapp/SearchList.dart';
import 'Colors.dart';
import 'package:flutter/material.dart';
import 'homePage.dart';
import 'Book.dart';
import 'BookFactory.dart';
import 'csvParser.dart';
class AdvBookSearch extends StatefulWidget {


  @override
  _AdvBookSearchState createState() => _AdvBookSearchState();
}


class _AdvBookSearchState extends State<AdvBookSearch> {
  TextEditingController title = TextEditingController();
  TextEditingController author = TextEditingController();
  TextEditingController description = TextEditingController();

  late SearchBooks books;
  late List<Book> search;

  @override
  void initState() {
    setSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Advanced Search: ', style: TextStyle(
              color: appColors.Cream
          ),
          ),
        ),

        body: DefaultTextStyle(
            style: TextStyle(
              color: appColors.Lavender,
              fontSize: 22.0,
            ),
            child: Center(
                child: Column(
                    children: <Widget>[
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          const Text('Title: '),

                        ],
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Search Value: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: searchBar,
                                    keyboardType: TextInputType.name,
                                    cursorColor: appColors.Lavender,
                                  ),
                                )
                            )
                          ]
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: appColors.Lavender
                              ),
                              child: Text('Search',
                                style: TextStyle(
                                    color: appColors.Cream
                                ),
                              ),
                              onPressed: () async{
                                switch (_selectedSearch) {
                                  case 0: //'Title',
                                    search = books.searchByTitle(searchBar.text);
                                //break;
                                  case 1: //'Author',
                                    search = books.searchByAuthor(searchBar.text);
                                //break;
                                  case 2: //'ISBN-13',
                                    search = books.searchByISBN13(searchBar.text);
                                //break;
                                  case 3: //'ISBN-10',
                                    search = books.searchByISBN10(int.parse(searchBar.text));
                                    break;
                                  case 4: //description
                                    search = books.searchByDescription(searchBar.text);
                                    break;
                                  case 5: //Release
                                    search = books.searchByRelease(searchBar.text);
                                    break;
                                  case 6: //Rating
                                    search = books.searchByRating(double.parse(searchBar.text));
                                    break;
                                  case 7://Review Count
                                    search = books.searchByReviewCount(int.parse(searchBar.text));
                                    break;
                                  case 8://Price
                                    search = books.searchByPrice(double.parse(searchBar.text));
                                    break;

                                }
                                Navigator.of(context).push(
                                    MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return SearchList(search);
                                        }));
                              },
                            ),
                          ]
                      )

                    ]
                )
            )
        )
    );
  }

  void setSearch() async{
    books = SearchBooks(await getBooks());
  }

  Future<List<Book>> getBooks() async {
    List<Book> list = [];
    list.addAll(BookFactory().makeBookList(await parseCSVData()));
    return list;
  }
}