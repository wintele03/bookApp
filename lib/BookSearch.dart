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
class BookSearch extends StatefulWidget {


  @override
   _BookSearchState createState() => _BookSearchState();
}


class _BookSearchState extends State<BookSearch> {
  TextEditingController searchBar = TextEditingController();
  late SearchBooks books;
  double _kItemExtent = 32.0;
  late List<Book> search;
  List<String> Search = <String>[
    'Title',
    'Author',
    'ISBN-13',
    'ISBN-10',
  ];
  int _selectedSearch = 0;

  @override
  void initState() {
setSearch();
  }

  void _showDialog(Widget child) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) =>
          Container(
            height: 216,
            padding: const EdgeInsets.only(top: 6.0),
            // The Bottom margin is provided to align the popup above the system navigation bar.
            margin: EdgeInsets.only(
              bottom: MediaQuery
                  .of(context)
                  .viewInsets
                  .bottom,
            ),
            // Provide a background color for the popup.
            color: appColors.Cream,
            // Use a SafeArea widget to avoid system overlaps.
            child: SafeArea(
              top: false,
              child: child,
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: appColors.black,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Basic Search: ', style: TextStyle(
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
                          const Text('Search by: '),
                          CupertinoButton(

                            padding: EdgeInsets.zero,
                            // Display a CupertinoPicker with list of fruits.
                            onPressed: () =>
                                _showDialog(
                                  CupertinoPicker(
                                    backgroundColor: appColors.Cream,
                                    magnification: 1.22,
                                    squeeze: 1.2,
                                    useMagnifier: true,
                                    itemExtent: _kItemExtent,
                                    // This sets the initial item.
                                    scrollController: FixedExtentScrollController(
                                      initialItem: _selectedSearch,
                                    ),
                                    // This is called when selected item is changed.
                                    onSelectedItemChanged: (int selectedItem) {
                                      setState(() {
                                        _selectedSearch = selectedItem;
                                      });
                                    },
                                    children:
                                    List<Widget>.generate(
                                        Search.length, (int index) {
                                      return Center(
                                          child: Text(Search[index],
                                            style: TextStyle(
                                                color: appColors.Lavender
                                            ),));
                                    }),
                                  ),
                                ),
                            // This displays the selected fruit name.
                            child: Text(
                              Search[_selectedSearch],
                              style: const TextStyle(
                                  fontSize: 22.0,
                                  color: appColors.Lavender
                              ),
                            ),
                          ),
                        ],
                      ),
    Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Text(
    'Search Value:', style: TextStyle(
    color: appColors.Lavender
    ),
    ),
    SizedBox(
      width: 3,
    ),
    Container(
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          color: appColors.Lavender,
          borderRadius: BorderRadius.circular(11),
        ),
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
                                    search = books.searchByTitle(searchBar.text, false);
                                  //break;
                                  case 1: //'Author',
                                  search = books.searchByAuthor(searchBar.text, false);
                                  //break;
                                  case 2: //'ISBN-13',
                                  search = books.searchByISBN13(searchBar.text, false);
                                  //break;
                                  case 3: //'ISBN-10',
                                    search = books.searchByISBN10(int.parse(searchBar.text), false);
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