import 'package:bookapp/Book.dart';

class SearchBooks {

  late List<Book> searchList = [];

  late List<Book> listOfBooks;

  SearchBooks(List<Book> books) {
    listOfBooks = books;
    searchList = [listOfBooks[0]];
  }

  List<Book> searchByTitle(String title) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.title.toLowerCase().contains(title.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByDescription(String description) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.description.toLowerCase().contains(description.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByAuthor(String author) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.author.toLowerCase().contains(author.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN10(int ISBN10) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.ISBN10.toString().contains(ISBN10.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByISBN13(String ISBN13) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.ISBN13.toLowerCase().contains(ISBN13.toLowerCase())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByRelease(DateTime release) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.release.toString().contains(release.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByEdition(int edition) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.edition.toString().contains(edition.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByBestSeller(bool bestSeller) {
    searchList.clear();

    for(Book b in listOfBooks) {

      //not XOR comparison
      if(!(b.bestSeller ^ bestSeller)) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByTopRated(bool topRated) {
    searchList.clear();

    for(Book b in listOfBooks) {

      //not XOR comparison
      if(!(b.topRated ^ topRated)) {
        searchList.add(b);
      }

    }

    return searchList;
  }

  List<Book> searchByRating(double rating) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.rating.toString().contains(rating.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByReviewCount(int reviewCount) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.reviewCount.toString().contains(reviewCount.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByPrice(double price) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.price.toString().contains(price.toString())) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  //List will only contain the book itself if the book is the only edition
  List<Book> hasDifferentEdition(Book book) {
    List<Book> editionList = [book];

    editionList += searchByTitle(book.title);
    editionList += searchByAuthor(book.author);
    searchList.clear();
    searchList = [book];

    for(int i = 0; i < editionList.length; i++) {
      if(!searchList.contains(editionList[i])) {
        searchList.add(editionList[i]);
      }
    }

    return searchList;
  }
}