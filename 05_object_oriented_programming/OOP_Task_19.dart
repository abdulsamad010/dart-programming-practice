void main() {
  Flight f = Flight(101, 50, 15000, "Dubai");
  Passenger p = Passenger("Ali", 9876);

  Booking b = Booking(1001, SeatClass.economy, f, p);
  BookingSystem system = BookingSystem();

  system.bT(b);
  print("Final Price: Rs. ${b.calculateFinalPrice()}");
  system.cT(b);
}

enum SeatClass { economy, business, first }

class Flight {
  int fN, sA, price;
  String dest;

  Flight(this.fN, this.sA, this.price, this.dest);
}

class Passenger {
  String name;
  int pN;
  Passenger(this.name, this.pN);
}

class Booking {
  int bId;
  SeatClass sClass;
  Flight f;
  Passenger p;
  Booking(this.bId, this.sClass, this.f, this.p);

  int calculateFinalPrice() {
    switch (sClass) {
      case SeatClass.economy:
        return f.price;
      case SeatClass.business:
        return f.price * 2;
      case SeatClass.first:
        return f.price * 3;
    }
  }
}

class BookingSystem {
  List<Booking> bL = [];
  void bT(Booking b) {
    bL.add(b);
    print("booking added");
  }

  void cT(Booking b) {
    bL.remove(b);
    print("booking cancelled");
  }
}