import 'package:bookapp/Book.dart';

class SearchBooks {

  late List<Book> searchList = [];
  late List<Book> listToSearch = [];

  late List<Book> listOfBooks;

  SearchBooks(List<Book> books) {
    listOfBooks = books;
    searchList = [listOfBooks[0]];
  }

  List<Book> searchByTitle(String title, [List<Book>? bookList]) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.title.toLowerCase().contains(title.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByDescription(String description, [List<Book>? bookList]) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.description.toLowerCase().contains(description.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByAuthor(String author, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
      print(bookList.length);
    }

    print(listToSearch.length);

    for (Book b in listToSearch) {
      if (b.author.toLowerCase().contains(author.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN10(int ISBN10, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.ISBN10.toString().contains(ISBN10.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN13(String ISBN13, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.ISBN13.toLowerCase().contains(ISBN13.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByRelease(DateTime release, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.release.toString().contains(release.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByEdition(int edition, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.edition.toString().contains(edition.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByBestSeller(bool bestSeller, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      //not XOR comparison
      if (!(b.bestSeller ^ bestSeller)) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByTopRated(bool topRated, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      //not XOR comparison
      if (!(b.topRated ^ topRated)) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByRating(double rating, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.rating.toString().contains(rating.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByReviewCount(int reviewCount, List<Book>? bookList) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.reviewCount.toString().contains(reviewCount.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByPrice(double price, [List<Book>? bookList]) {
    searchList.clear();

    listToSearch = listOfBooks;
    if(bookList != null) {
      listToSearch = bookList;
    }

    for (Book b in listToSearch) {
      if (b.price.toString().contains(price.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  //List will only contain the book itself if the book is the only edition
  List<Book> hasDifferentEdition(Book book) {
    List<Book> titleList;
    List<Book> authorList;

    titleList = searchByTitle(book.title, null);
    print(titleList.length);
    authorList = searchByAuthor(book.author, titleList);


    return authorList;
  }
}