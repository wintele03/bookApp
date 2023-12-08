import 'package:flutter_test/flutter_test.dart';
import 'package:bookapp/Book.dart';
import 'package:bookapp/SearchBooks.dart';
import 'package:bookapp/MultiFieldSearch.dart';

void main() {
  Book book1 = Book("title", "description", "author", 1, "ISBN13", DateTime.now(), 1, true, false, 0.0, 5, 200.5);

  Book book2 = Book("TITLE2", "DESCRIPTION2", "AUTHOR2", 2, "ISBN132", DateTime.utc(20203, 12, 1), 4, false, true, 1.0, 7, 250.5);

  Book book3 = Book("TITL", "DESCRIPTIO", "AUTHO", 1, "ISBN1", book1.release, 1, true, false, 0.0, 5, 200.5);

  List<Book> bookList = [book1, book2, book3];
  SearchBooks s = SearchBooks(bookList);
  MultiFieldSearch Mf = MultiFieldSearch();

  List<Book> compareList = [];

  test("empty search", () {
    compareList = Mf.Search("", "", "", "", "", "", "", "", "", "", "", "", s);
    assert(compareList.contains(book1));
    assert(compareList.contains(book2));
    assert(compareList.contains(book3));
  }
  );

  test("two field search", () {
    compareList = Mf.Search("titl", "description", "", "", "", "", "", "", "", "", "", "", s);
    assert(compareList.contains(book1));
    assert(compareList.contains(book2));
    assert(!compareList.contains(book3));
  }
  );
  test("nothing search", () {
    compareList = Mf.Search("titl", "description", "x", "x", "x", "x", "x", "x", "x", "x", "x", "x", s);
    assert(!compareList.contains(book1));
    assert(!compareList.contains(book2));
    assert(!compareList.contains(book3));
  }
  );

}