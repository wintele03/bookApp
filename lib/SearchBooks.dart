import 'package:bookapp/Book.dart';

class SearchBooks {

  late List<Book> searchList = [book];

  //What can I say except: delete this
  final Book book = Book("title", "description", "author", 10, "ISBN13", DateTime.now(), 1, true, true, 4.0, 100, 4.50);

  //delete this later, replace "listOfBooks" with whatever stores book objects
  late List<Book> listOfBooks = [book, book];

  List<Book> searchByTitle(String title) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.title.contains(title)) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByDescription(String description) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.description.contains(description)) {
        searchList.add(b);
      }
    }

    return searchList;
  }

  List<Book> searchByAuthor(String author) {
    searchList.clear();

    for(Book b in listOfBooks) {
      if(b.author.contains(author)) {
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
      if(b.ISBN13.contains(ISBN13)) {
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
}