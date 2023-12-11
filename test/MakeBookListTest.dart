import 'package:flutter_test/flutter_test.dart';
import 'package:bookapp/Book.dart';
import 'package:bookapp/BookFactory.dart';
import 'dart:core';

void main(){
  List<List<String>> input = [["title", "description", "author", "10", "ISBN13", "2023-11-01", "1", "Yes", "Yes", "4.0", "1", "\$1.00"],["title", "description", "author", "x", "ISBN13", "x", "x", "Yxs", "Yxs", "x", "x", "x"]];
  BookFactory Factory = new BookFactory();
  List<Book> books = Factory.makeBookList(input);
  final nextBook = books[0];
  test("correct title", () {
    expect("title", nextBook.title);
  });
  test("correct description", () {
    expect("description", nextBook.description);
  });
  test("correct author", () {
    expect("author", nextBook.author);
  });
  test("correct ISBN10", () {
    expect(10, nextBook.ISBN10);
  });
  test("correct ISBN13", () {
    expect("ISBN13", nextBook.ISBN13);
  });
  test("correct release Date", () {
    expect(DateTime(2023, 11, 01), nextBook.release);
  });
  test("correct edition", () {
    expect(1, nextBook.edition);
  });
  test("correct best seller status", () {
    expect(true, nextBook.bestSeller);
  });
  test("correct top rated status", () {
    expect(true, nextBook.topRated);
  });
  test("correct rating", () {
    expect(4.0, nextBook.rating);
  });
  test("correct review count", () {
    expect(1, nextBook.reviewCount);
  });
  test("correct price", ()
  {
    expect(1.00, nextBook.price);
  });
  final newBook = books[1];

  test("correct ISBN10, improper input", () {
    expect(0, newBook.ISBN10);
  });

  test("correct release Date, improper input", () {
    expect(DateTime(0), newBook.release);
  });
  test("correct edition, improper input", () {
    expect(1, newBook.edition);
  });
  test("correct best seller status, improper input", () {
    expect(false, newBook.bestSeller);
  });
  test("correct top rated status, improper input", () {
    expect(false, newBook.topRated);
  });
  test("correct rating, improper input", () {
    expect(0.0, newBook.rating);
  });
  test("correct review count, improper input", () {
    expect(0, newBook.reviewCount);
  });
  test("correct price, improper input", ()
  {
    expect(9999.99, newBook.price);
  });
}