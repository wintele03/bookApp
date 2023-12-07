// import 'Colors.dart';
// import 'BookSearch.dart';
// import 'SearchList.dart';
//
// import 'package:flutter/material.dart';
//
// class SearchSelector extends StatefulWidget {
//
//   @override
//   _SearchSelector createState() => _SearchSelector();
//
// }
//
// class _SearchSelector extends State<SearchSelector> with TickerProviderStateMixin {
//   late TabController tabController;
//   @override
//   void initState() {
//     super.initState();
//     tabController = TabController(
//         length: 3,
//         vsync: this
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           leading: IconButton(
//             icon: Icon(Icons.arrow_back_sharp, color: appColors.Cream),
//             onPressed: () => Navigator.of(context).pop(),
//           ),
//           title: Text("Book Search"),
//           centerTitle: true,
//           backgroundColor: appColors.darkRed,
//         ),
//         body: DefaultTabController(
//           length: 2,
//           child: Stack(
//               children: <Widget>[
//                 Container(
//                   height: double.infinity,
//                   width: double.infinity,
//                 ),
//                 Scaffold(
//                     backgroundColor: appColors.darkCream,
//                     bottomNavigationBar: Padding(
//                       padding: EdgeInsets.only(bottom: 15),
//                       child: TabBar(
//                         controller: tabController,
//                         tabs: <Widget>[
//                           Tab(icon: Icon(Icons.search_rounded),),
//                           Tab(icon: Icon(Icons.list_alt_rounded),),
//                         ],
//                         labelColor: appColors.Red,
//                         indicator: UnderlineTabIndicator(
//                           borderSide: BorderSide(color: appColors.Red, width: 4.0),
//                           insets: EdgeInsets.only(bottom: 44),
//                         ),
//                         unselectedLabelColor: Colors.grey,
//                       ),
//                     ),
//                     body: TabBarView(
//                       controller: tabController,
//                       children: <Widget>[
//                         BookSearch(),
//                         SearchList(),
//                       ],
//                     )
//                 )
//               ]
//           ),
//         )
//     );
//   }
// }