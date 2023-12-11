import 'package:flutter_test/flutter_test.dart';
import 'package:bookapp/Book.dart';
import 'package:bookapp/SearchBooks.dart';

void main() {
  Book book1 = Book("title", "description", "author", 1, "ISBN13", DateTime.now(), 1, true, false, 0.0, 5, 200.5);

  Book book2 = Book("TITLE2", "DESCRIPTION2", "AUTHOR2", 2, "ISBN132", DateTime.utc(20203, 12, 1), 4, false, true, 1.0, 7, 250.5);

  Book book3 = Book("TITL", "DESCRIPTIO", "AUTHO", 1, "ISBN1", book1.release, 1, true, false, 0.0, 5, 200.5);

  List<Book> bookList = [book1, book2, book3];
  SearchBooks s = SearchBooks(bookList);

  List<Book> compareList = [bookList[0]];

  test("Test title search", () {
    compareList.clear();

    compareList = s.searchByTitle(book1.title, false);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test description search", () {
    compareList.clear();

    compareList = s.searchByDescription(book1.description, false);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test author search", () {
    compareList.clear();

    compareList = s.searchByAuthor(book1.author, false);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test ISBN10 search", () {
    compareList.clear();

    compareList = s.searchByISBN10(book1.ISBN10, false);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test ISBN13 search", () {
    compareList.clear();

    compareList = s.searchByISBN13(book1.ISBN13, false);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test release search", () {
    compareList.clear();

    compareList = s.searchByRelease(book1.release);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test bestSeller search", () {
    compareList.clear();

    compareList = s.searchByBestSeller(book1.bestSeller);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test topRated search", () {
    compareList.clear();

    compareList = s.searchByTopRated(book1.topRated);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test rating search", () {
    compareList.clear();

    compareList = s.searchByRating(0.5, 2);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test reviewCount search", () {
    compareList.clear();

    compareList = s.searchByReviewCount(6, 2);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test price search", () {
    compareList.clear();

    compareList = s.searchByPrice(210.0, 2);
    assert(compareList.contains(book1) && compareList.length == 2);
  });

  test("Test different edition", () {
    compareList.clear();

    compareList = s.hasDifferentEdition(book1, true);

    assert(compareList.contains(book1) && compareList.length == 1);
  });
}