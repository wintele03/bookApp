
import 'package:bookapp/SearchBooks.dart';
import 'Book.dart';


class MultiFieldSearch{
List<Book> Search(String title, String description, String author, String ISBN10, String ISBN13, String release, String edition,
    String bestSeller, String topRated, int Sort, SearchBooks books) {
  List<Book> list = books.listOfBooks;
  if(title != ""){
      list = and(list,books.searchByTitle(title, false));
    }

  if(description != ""){
  list = and(list, books.searchByDescription(description, false));
  }
  if (author != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByAuthor(author, false));
    }
  }
  if (ISBN10 != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByISBN10(int.parse(ISBN10), false));
    }
  }
  if (ISBN13 != ""){
    if(list.isNotEmpty){
      list = and(list, books.searchByISBN13(ISBN13, false));
    }
  }
  if (release != ""){
    if(list.isNotEmpty){
      //TODO: add as datetime
      list = and(list, books.searchByRelease(release as DateTime));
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
switch(Sort){
    /*
        'None',
    'Price (High - Low)',
    'Review Count (High - Low)',
    'Rating (High - Low)',
    'Price (Low - High)',
    'Review Count (Low - High)',
    'Rating (Low - High)',
     */
  case 1: sortByPrice(false, list);
  break;
  case 2: sortByReviewCount(false, list);
  break;
  case 3: sortByRating(false, list);
  break;
  case 4: sortByPrice(true, list);
  break;
  case 5: sortByReviewCount(true, list);
  break;
  case 6: sortByRating(true, list);
  break;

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
 sortByPrice(true, list);
 return list;
}
void sortByPrice(bool ascending, List<Book> list){
  if(ascending) {
    list.sort((a, b) => a.price.compareTo(b.price));
  }
  else{
    list.sort((a, b) => b.price.compareTo(a.price));
  }
}
void sortByRating(bool ascending, List<Book> list){
  if(ascending) {
    list.sort((a, b) => a.rating.compareTo(b.rating));
  }
  else{
    list.sort((a, b) => b.rating.compareTo(a.rating));
  }
}
void sortByReviewCount(bool ascending, List<Book> list){
  if(ascending) {
    list.sort((a, b) => a.reviewCount.compareTo(b.reviewCount));
  }
  else{
    list.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
  }
}
}