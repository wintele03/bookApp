import 'dart:core';
import 'package:bookapp/SearchBooks.dart';
import 'package:flutter/cupertino.dart';
import 'package:bookapp/SearchList.dart';
import 'Colors.dart';
import 'MultiFieldSearch.dart';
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
  TextEditingController edition = TextEditingController();
  TextEditingController ISBN13 = TextEditingController();
  TextEditingController ISBN10 = TextEditingController();
  TextEditingController release = TextEditingController();
  bool? BSt = false;
  bool? BSf = false;
  bool? TRt = false;
  bool? TRf = false;
  late SearchBooks books;
  MultiFieldSearch MFS = MultiFieldSearch();
  late List<Book> search;
  int _selectedSort = 0;
  double _kItemExtent = 32.0;
  List<String> sort = <String>[
    'None',
    'Price (High - Low)',
    'Review Count (High - Low)',
    'Rating (High - Low)',
    'Price (Low - High)',
    'Review Count (Low - High)',
    'Rating (Low - High)',
  ];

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
            color: appColors.black,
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
    Color getColor(Set<MaterialState> states) {
      const Set<MaterialState> interactiveStates = <MaterialState>{
        MaterialState.pressed,
        MaterialState.hovered,
        MaterialState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return appColors.Blue;
      }
      return appColors.Lavender;
    }
    Color getColor1(Set<MaterialState> states) {
      const Set<MaterialState> interactiveStates = <MaterialState>{
        MaterialState.pressed,
        MaterialState.hovered,
        MaterialState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return appColors.Blue;
      }
      return appColors.Orange;
    }
    return Scaffold(
        backgroundColor: appColors.darkCream,
        appBar: AppBar(
          backgroundColor: appColors.Orange,
          title: Text('Advanced Search: ', style: TextStyle(
              color: appColors.Cream
          ),
          ),
        ),

        body: ListView(
                    children: <Widget>[
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          const Text('Search By: ',
                          style: TextStyle(
                            color: appColors.Lavender
                          )
                            ,),

                        ],
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Title: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                            //     decoration: BoxDecoration(
                            //   shape: BoxShape.rectangle,
                            //   color: appColors.Lavender,
                            //   borderRadius: BorderRadius.circular(11),
                            // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(

                                    controller: title,
                                    keyboardType: TextInputType.name,
                                    cursorColor: appColors.Lavender,
                                  ),
                                )
                            ),Text(
                              'Edition: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Lavender,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: edition,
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
                            Text(
                              'Author: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Orange,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: author,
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
                            Text(
                              'Description: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Lavender,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: description,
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
                            Text(
                              'ISBN: 13 ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Orange,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: ISBN13,
                                    keyboardType: TextInputType.name,
                                    cursorColor: appColors.Lavender,
                                  ),
                                )
                            ),
                            Text(
                              '10 ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Orange,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: ISBN10,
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
                            Text(
                              'Release: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Container(
                                // decoration: BoxDecoration(
                                //   shape: BoxShape.rectangle,
                                //   color: appColors.Lavender,
                                //   borderRadius: BorderRadius.circular(11),
                                // ),
                                height: 40,
                                width: 60,
                                child: Center(
                                  child:TextField(
                                    controller: release,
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
                            Text(
                              'Sort By: ', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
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
                                        initialItem: _selectedSort,
                                      ),
                                      // This is called when selected item is changed.
                                      onSelectedItemChanged: (int selectedItem) {
                                        setState(() {
                                          _selectedSort = selectedItem;
                                        });
                                      },
                                      children:
                                      List<Widget>.generate(
                                          sort.length, (int index) {
                                        return Center(
                                            child: Text(sort[index],
                                              style: TextStyle(
                                                  color: appColors.Lavender
                                              ),));
                                      }),
                                    ),
                                  ),
                              // This displays the selected fruit name.
                              child: Text(
                                sort[_selectedSort],
                                style: const TextStyle(
                                    fontSize: 22.0,
                                    color: appColors.Lavender
                                ),
                              ),
                            ),
                          ]
                      ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Best Seller? Y', style: TextStyle(
                        color: appColors.Lavender
                    ),
                    ),
                    Checkbox(
            checkColor: appColors.Cream,
            fillColor: MaterialStateProperty.resolveWith(getColor),
          value: BSt,
          onChanged: (bool? value) {
            setState(() {
              BSf = false;
              BSt = value!;
            });
          },
        ),
                    Text(
                      'N', style: TextStyle(
                        color: appColors.Lavender
                    ),
                    ),
                    Checkbox(
                      checkColor: appColors.Cream,
                      fillColor: MaterialStateProperty.resolveWith(getColor),
                      value: BSf,
                      onChanged: (bool? value) {
                        setState(() {
                          BSt = false;
                          BSf = value!;
                        });
                      },
                    )
                ]
            ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Top Rated? Y', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Checkbox(
                              checkColor: appColors.black,
                              fillColor: MaterialStateProperty.resolveWith(getColor),
                              value: TRt,
                              onChanged: (bool? value) {
                                setState(() {
                                  TRf = false;
                                  TRt = value!;
                                });
                              },
                            ),
                            Text(
                              'N', style: TextStyle(
                                color: appColors.Lavender
                            ),
                            ),
                            Checkbox(
                              checkColor: appColors.black,
                              fillColor: MaterialStateProperty.resolveWith(getColor),
                              value: TRf,
                              onChanged: (bool? value) {
                                setState(() {
                                  TRt = false;
                                  TRf = value!;
                                });
                              },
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
                                    color: appColors.black
                                ),
                              ),
                              onPressed: () async{
                                String BS = "";
                                String TR = "";
                                if(BSt == true){
                                  BS = "true";
                                }
                                else if(BSf == true){
                                  BS = "false";
                                }
                                if(TRt == true){
                                  TR = "true";
                                }
                                else if(TRf == true){
                                  TR = "false";
                                }

                                search = MFS.Search(title.text, description.text, author.text, ISBN10.text, ISBN13.text, release.text, edition.text, BS, TR, _selectedSort, books);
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