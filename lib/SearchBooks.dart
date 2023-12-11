import 'package:bookapp/Book.dart';

class SearchBooks {

  late List<Book> searchList = [];

  late List<Book> listOfBooks;

  SearchBooks(List<Book> books) {
    listOfBooks = books;
    searchList = [listOfBooks[0]];
  }

  List<Book> searchByTitle(String title, bool isExact) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.title.toLowerCase().contains(title.toLowerCase()) && !isExact) {
        searchList.add(b);
      } else if(b.title == title && isExact) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByDescription(String description, bool isExact) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.description.toLowerCase().contains(description.toLowerCase()) && !isExact) {
        searchList.add(b);
      } else if(b.description == description && isExact) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByAuthor(String author, bool isExact) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.author.toLowerCase().contains(author.toLowerCase()) && !isExact) {
        searchList.add(b);
      } else if(b.author == author && isExact) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN10(int ISBN10, bool isExact) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.ISBN10.toString().contains(ISBN10.toString()) && !isExact) {
        searchList.add(b);
      } else if(b.ISBN10 == ISBN10) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN13(String ISBN13, bool isExact) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.ISBN13.toLowerCase().contains(ISBN13.toLowerCase()) && !isExact) {
        searchList.add(b);
      } else if(b.ISBN13 == ISBN13 && isExact) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByRelease(DateTime release) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.release == release) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByEdition(int edition) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.edition == edition) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByBestSeller(bool bestSeller) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.bestSeller == bestSeller) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByTopRated(bool topRated) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.topRated == topRated) {
        searchList.add(b);
      }

    }

    return searchList;
  }

  //isGreater has different results based on the number
  /*
   0: is equal
   1: reviewCount entered is less than
   2: reviewCount entered is greater than
   */
  List<Book> searchByRating(double rating, int isGreater) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(isGreater == 0 && b.rating == rating) {
        searchList.add(b);
      } else if(isGreater == 1 && b.rating > rating) {
        searchList.add(b);
      } else if(isGreater == 2 && b.rating < rating) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  //isGreater has different results based on the number
  /*
   0: is equal
   1: reviewCount entered is less than
   2: reviewCount entered is greater than
   */
  List<Book> searchByReviewCount(int reviewCount, int isGreater) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(isGreater == 0 && b.reviewCount == reviewCount) {
        searchList.add(b);
      } else if(isGreater == 1 && b.reviewCount > reviewCount) {
        searchList.add(b);
      } else if(isGreater == 2 && b.reviewCount < reviewCount) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  //isGreater has different results based on the number
  /*
   0: is equal
   1: price entered is less than
   2: price entered is greater than
   */
  List<Book> searchByPrice(double price, int isGreater) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(isGreater == 0 && b.price == price) {
        searchList.add(b);
      } else if(isGreater == 1 && b.price > price) {
        searchList.add(b);
      } else if(isGreater == 2 && b.price < price) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  //List will only contain the book itself if the book is the only edition
  List<Book> hasDifferentEdition(Book book, bool isExact) {
    return searchByTitle(book.title, isExact);
  }
}