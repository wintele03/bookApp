import 'package:flutter_test/flutter_test.dart';
import 'package:bookapp/Book.dart';
import 'package:bookapp/SearchBooks.dart';

void main() {

  SearchBooks s = SearchBooks();

  //replace with bookList
  List<Book> bookList = s.listOfBooks;
  List<Book> compareList = [bookList[0]];

  Book compareBook = bookList[0];

  test("Test title search", () {
    compareList.clear();
    compareList = s.searchByTitle(compareBook.title);
    assert(compareList.contains(compareBook));
  });

  test("Test description search", () {
    compareList.clear();
    compareList = s.searchByDescription(compareBook.description);
    assert(compareList.contains(compareBook));
  });

  test("Test author search", () {
    compareList.clear();
    compareList = s.searchByAuthor(compareBook.author);
    assert(compareList.contains(compareBook));
  });

  test("Test ISBN10 search", () {
    compareList.clear();
    compareList = s.searchByISBN10(compareBook.ISBN10);
    assert(compareList.contains(compareBook));
  });

  test("Test ISBN13 search", () {
    compareList.clear();
    compareList = s.searchByISBN13(compareBook.ISBN13);
    assert(compareList.contains(compareBook));
  });

  test("Test release search", () {
    compareList.clear();
    compareList = s.searchByRelease(compareBook.release);
    assert(compareList.contains(compareBook));
  });

  test("Test bestSeller search", () {
    compareList.clear();

    compareList = s.searchByBestSeller(compareBook.bestSeller);
    assert(compareList.contains(compareBook));
  });

  test("Test topRated search", () {
    compareList.clear();

    compareList = s.searchByTopRated(compareBook.topRated);
    assert(compareList.contains(compareBook));
  });

  test("Test rating search", () {
    compareList.clear();
    compareList = s.searchByRating(compareBook.rating);
    assert(compareList.contains(compareBook));
  });

  test("Test reviewCount search", () {
    compareList.clear();
    compareList = s.searchByReviewCount(compareBook.reviewCount);
    assert(compareList.contains(compareBook));
  });

  test("Test price search", () {
    compareList.clear();
    compareList = s.searchByPrice(compareBook.price);
    assert(compareList.contains(compareBook));
  });
}