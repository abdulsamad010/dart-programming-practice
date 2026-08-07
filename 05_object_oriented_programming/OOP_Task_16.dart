void main() {
  Restaurant restaurant = Restaurant(<MenuItem>[]);

  restaurant.menu.add(MenuItem("Soup", 500, "starter", Categories.starter));
  restaurant.menu.add(MenuItem("Biryani", 1200, "main", Categories.main));
  restaurant.menu.add(
    MenuItem("Ice Cream", 300, "dessert", Categories.dessert),
  );

  Order sampleOrder = Order(1, <MenuItem>[]);
  restaurant.placeOrder(["Soup", "Biryani", "Ice Cream"], sampleOrder);
}

class MenuItem {
  String name, category;
  int price;
  Categories cata;
  MenuItem(this.name, this.price, this.category, this.cata);
}

class Order {
  int oId;
  List<MenuItem> m;
  Order(this.oId, this.m);
}

enum Categories { starter, main, dessert }

class Restaurant {
  List<MenuItem> menu;
  Restaurant(this.menu);

  void placeOrder(List<String> iN, Order o) {
    double total = 0;

    for (var i = 0; i < menu.length; i++) {
      for (var j = 0; j < iN.length; j++) {
        if (menu[i].name == iN[j]) {
          total += menu[i].price;
          o.m.add(menu[i]);

          switch (menu[i].cata) {
            case Categories.starter:
              print("Starter: ${menu[i].name}");
              break;
            case Categories.main:
              print("Main: ${menu[i].name}");
              break;
            case Categories.dessert:
              print("Dessert: ${menu[i].name}");
              break;
          }
        }
      }
    }

    double service = total * 10 / 100;
    double finalBill = total + service;

    print("Total: $total");
    print("Service Charge: $service");
    print("Final Bill: $finalBill");
  }
}
