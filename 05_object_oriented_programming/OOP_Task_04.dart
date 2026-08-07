import 'dart:io';

void main() {
  RentalShop shop = RentalShop();
  int choice = 1;

  while (choice != 0) {
    print("1. Rent Car, 2. Rent Bike, 3. Show Fleet, 0. Exit");
    choice = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (choice) {
      case 1:
        print("Enter model");
        int model = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        print("Enter name");
        String name = stdin.readLineSync() ?? '';
        print("Enter number");
        int number = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        print("Enter days");
        int days = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        shop.rent(model, name, number, days, true);
        break;

      case 2:
        print("Enter model");
        int model = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        print("Enter name");
        String name = stdin.readLineSync() ?? '';
        print("Enter number");
        int number = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        print("Enter days");
        int days = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        shop.rent(model, name, number, days, false);
        break;

      case 3:
        shop.showFleet();
        break;
    }
  }
}

abstract class Rentable {
  int model;
  String name;
  int number;
  int days;
  Rentable(this.model, this.name, this.number, this.days);
  void startRental(int days);
  void calculateRent(int days);
}

class Car extends Rentable {
  Car(super.model, super.name, super.number, super.days);
  int rent = 3000;
  @override
  void startRental(int days) {
    print("Car rented successfully");
    print("Duration: $days");
  }

  @override
  void calculateRent(int days) {
    print("rent is: ${days * rent}");
  }
}

class Bike extends Rentable {
  Bike(super.model, super.name, super.number, super.days);
  int rent = 800;
  @override
  void startRental(int days) {
    print("Bike rented successfully");
    print("Duration: $days");
  }

  @override
  void calculateRent(int days) {
    print("rent is: ${days * rent}");
  }
}

class RentalShop {
  List<Rentable> l1 = [];
  void rent(int model, String name, int number, int days, bool isCar) {
    if (isCar) {
      Car c = Car(model, name, number, days);
      l1.add(c);
      c.startRental(days);
      c.calculateRent(days);
    } else {
      Bike b = Bike(model, name, number, days);
      l1.add(b);
      b.startRental(days);
      b.calculateRent(days);
    }
  }

  void showFleet() {
    if (l1.isEmpty) {
      print("Empty");
    }
    for (int i = 0; i < l1.length; i++) {
      print("${l1[i].name}, ${l1[i].number}, ${l1[i].days}");
    }
  }
}
