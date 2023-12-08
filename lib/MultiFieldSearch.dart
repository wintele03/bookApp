
import 'package:bookapp/SearchBooks.dart';
import 'Book.dart';


class MultiFieldSearch{
List<Book> Search(String title, String description, String author, String ISBN10, String ISBN13, String release, String edition,
    String bestSeller, String topRated, String rating, String reviewCount, String price, SearchBooks books) {
  List<Book> list = books.listOfBooks;
  if(title != ""){
      list = and(list,books.searchByTitle(title));
    }

  if(description != ""){
  list = and(list, books.searchByDescription(description));
  }
  if (author != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByAuthor(author));
    }
  }
  if (ISBN10 != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByISBN10(int.parse(ISBN10)));
    }
  }
  if (ISBN13 != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByISBN13(ISBN13));
    }
  }
  if (release != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByRelease(release));
    }
  }
  if (edition != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByEdition(int.parse(edition)));
    }
  }
  if (bestSeller != ""){
    if(list.isNotEmpty){
    bool BS;
    if(bestSeller == "true"){
      BS = true;
    }
    else{
      BS = false;
    }
      list = and(list, books.searchByBestSeller(BS));
    }
  }
  if (topRated != ""){
    if(list.isNotEmpty){
    bool TR;
    if(topRated == "true"){
      TR = true;
    }
    else{
      TR = false;
    }
      list = and(list, books.searchByTopRated(TR));
    }
  }
  if (rating != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByRating(double.parse(rating)));
    }
  }
  if (reviewCount != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByReviewCount(int.parse(reviewCount)));
    }
  }
  if (price != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByPrice(double.parse(price)));
    }
  }

  return list;
}
List<Book> and(List<Book> lhs, List<Book> rhs){
 List<Book> list = [];
 for (int i = 0; i < lhs.length;i++){
   if(rhs.contains(lhs[i])){
     list.add(lhs[i]);
   }
 }


 return list;
}
}