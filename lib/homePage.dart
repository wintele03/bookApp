import 'dart:core';
import 'package:bookapp/Sound%20Page/soundPage.dart';

import 'BookSearch.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Alarm.dart';
import 'Colors.dart';
import 'AdvBookSearch.dart';
import 'Youtube Videos/youtubeVideos.dart';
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
                    backgroundColor: appColors.black,
                    appBar: AppBar(
                      backgroundColor: appColors.Orange,
                    ),
                    body: Center(
                        child: Column(
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.only(
                                    top: 50.0, bottom: 30.0),
                                child: Text("Spoookyyy Search",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: appColors.Lavender),
                                  textAlign: TextAlign.center,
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
                                      backgroundColor: appColors.Orange
                                  ),
                                  icon: Icon(Icons.search,
                                      color: appColors.black),
                                  label: Text('Book Search', style:
                                  TextStyle(
                                      color: appColors.black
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
                              SizedBox(height: 20),
                              SizedBox(
                                width: 250,
                                height: 60,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              25.0)
                                      ),
                                      backgroundColor: appColors.Lavender
                                  ),
                                  icon: Icon(Icons.video_library,
                                      color: appColors.black),
                                  label: Text('Videos', style:
                                  TextStyle(
                                      color: appColors.black
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (
                                            BuildContext context) {
                                          return YoutubeVideos();
                                        }));
                                  },
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              SizedBox(
                                width: 250,
                                height: 60,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              25.0)
                                      ),
                                      backgroundColor: appColors.Orange
                                  ),
                                  icon: Icon(Icons.settings,
                                      color: appColors.black),
                                  label: Text('Advanced Book Search', style:
                                  TextStyle(
                                      color: appColors.black
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (
                                            BuildContext context) {
                                          return AdvBookSearch();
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
                                    backgroundColor: appColors.Lavender,
                                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                                  ),
                                  icon: Icon(Icons.alarm, color: appColors.black),
                                  label: Text('Alarms', style:
                                  TextStyle(
                                      color: appColors.black
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
                                      return AlarmApp();
                                    }));
                                  },
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              SizedBox(
                                width: 250,
                                height: 60,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                              25.0)
                                      ),
                                      backgroundColor: appColors.Orange
                                  ),
                                  icon: Icon(Icons.audiotrack_rounded,
                                      color: appColors.black),
                                  label: Text('Study Music', style:
                                  TextStyle(
                                      color: appColors.black
                                  ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (
                                            BuildContext context) {
                                          return SoundPage();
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
                                    backgroundColor: appColors.Lavender,
                                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                                  ),
                                  icon: Icon(Icons.assignment_add, color: appColors.black),
                                  label: Text('Book Details', style:
                                  TextStyle(
                                      color: appColors.black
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
