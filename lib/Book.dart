class Book {
  String title;
  String description;
  String author;
  int ISBN10;
  String ISBN13;
  DateTime release;
  int edition;
  bool bestSeller;
  bool topRated;
  double rating;
  int reviewCount;
  double price;

  Book(this.title, this.description, this.author, this.ISBN10, this.ISBN13,
      this.release, this.edition,
      this.bestSeller, this.topRated, this.rating, this.reviewCount,
      this.price);
}