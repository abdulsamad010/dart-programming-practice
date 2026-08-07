class InsufficientStockException implements Exception {
  @override
  String toString() {
    return "Insufficient stock available.";
  }
}

void main() {
  Product p1 = Product("Laptop", 1, 10, 50000);
  Product p2 = Product("Phone", 2, 5, 25000);

  ShopingCart cart = ShopingCart();

  cart.addProduct(p1, 2);
  cart.addProduct(p2, 1);

  try {
    cart.checkout();
  } catch (e) {
    print(e);
  }
}

class Product {
  int id, price, stock;
  String name;

  Product(this.name, this.id, this.stock, this.price);

  void redStock(int qty) {
    if (qty > stock) {
      throw InsufficientStockException();
    }
    stock = stock - qty;
    print("stock updated after purchase");
  }
}

class ShopingCart {
  List<Product> shop = [];
  List<int> quantities = [];

  void addProduct(Product p, int qty) {
    shop.add(p);
    quantities.add(qty);
  }

  void removePro(int id) {
    bool found = false;

    for (int i = 0; i < shop.length; i++) {
      if (shop[i].id == id) {
        shop.removeAt(i);
        quantities.removeAt(i);
        print("product removed");
        found = true;
        break;
      }
    }

    if (!found) {
      print("product not found");
    }
  }

  void checkout() {
    int price = 0;
    for (int i = 0; i < shop.length; i++) {
      price = price + shop[i].price * quantities[i];
      shop[i].redStock(quantities[i]);
    }
    print("Total Price is: $price");
  }
}
