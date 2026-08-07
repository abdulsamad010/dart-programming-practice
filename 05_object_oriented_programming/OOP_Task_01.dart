import 'dart:io';

void main() {
  int i = 1;
  Library l = Library();
  while (i != 0) {
    print("Library Book Management System");
    print(
      "1 to add, 2 to find book, 3 to list avalible books, 4 to borrow book, 5 to return book, 0 to exit",
    );

    print("Enter");
    i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (i == 1) {
      print("Enter title");
      var title = stdin.readLineSync() ?? '';
      print("Enter author");
      var author = stdin.readLineSync() ?? '';
      print("Enter isbn in numbers");
      int isbn = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

      l.addBook(title, author, isbn, true);
    } else if (i == 2) {
      print("Enter isbn in numbers");
      var isbn = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
      l.findBookByIsbn(isbn);
    } else if (i == 3) {
      l.listAvailibleBooks();
    } else if (i == 4) {
      print("Enter isbn in numbers");
      var isbn = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
      l.borrowBook(isbn);
    } else if (i == 5) {
      print("Enter isbn in numbers");
      var isbn = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
      l.returnBook(isbn);
    }
  }
}

class Book {
  var _title, _author, _isbn, _isAvailable;

  Book(this._title, this._author, this._isbn, this._isAvailable);

  String getBook() {
    return "$_title, $_author, $_isbn, $_isAvailable";
  }

  bool getBookAvailability() {
    return _isAvailable;
  }

  int getBookIsbn() {
    return _isbn;
  }

  void setBorrowBook() {
    _borrowBook();
  }

  void setReturnBook() {
    _returnBook();
  }

  void _borrowBook() {
    if (_isAvailable == true) {
      _isAvailable = false;
      print("Book Issued");
    } else {
      print("operation failed");
    }
  }

  void _returnBook() {
    if (_isAvailable == false) {
      _isAvailable = true;
      print("Book Returned");
    } else {
      print("Book already Returned");
    }
  }
}

class Library {
  List<Book> books = [];

  void addBook(var title, var author, var isbn, var isAvailable) {
    books.add(Book(title, author, isbn, isAvailable));
    print("book added");
  }

  void findBookByIsbn(int isbn) {
    bool j = false;
    for (int i = 0; i < books.length; i++) {
      if (books[i].getBookIsbn() == isbn) {
        print("Book Found:");
        print("${books[i].getBook()}");
        j = true;
      }
    }
    if (j == false) {
      print("not found");
    }
  }

  void listAvailibleBooks() {
    print("All avalible books with Details:");

    if (books.isEmpty) {
      print("Empty");
      return;
    }
    for (int i = 0; i < books.length; i++) {
      if (books[i].getBookAvailability() == true) {
        print("${books[i].getBook()}");
      }
    }
  }

  void borrowBook(isbn) {
    bool found = false;
    for (int i = 0; i < books.length; i++) {
      if (books[i].getBookIsbn() == isbn) {
        books[i].setBorrowBook();
        found = true;
      }
    }
    if (!found) {
      print("Book not found");
    }
  }

  void returnBook(isbn) {
    bool found = false;
    for (int i = 0; i < books.length; i++) {
      if (books[i].getBookIsbn() == isbn) {
        books[i].setReturnBook();
        found = true;
      }
    }
    if (!found) {
      print("Book not found");
    }
  }
}
