void main() {
  Order order1 = Order(101, 1000, JC());
  Order order2 = Order(102, 2000, EP());
  Order order3 = Order(103, 3000, CC());

  print("Order ID: ${order1.oId}");
  print("Payment Method: JazzCash");
  order1.pM.pay(order1.amount);

  print("\nOrder ID: ${order2.oId}");
  print("Payment Method: EasyPaisa");
  order2.pM.pay(order2.amount);

  print("\nOrder ID: ${order3.oId}");
  print("Payment Method: CreditCard");
  order3.pM.pay(order3.amount);
}

abstract class PaymentMethod {
  void pay(double amount);
}

class JC extends PaymentMethod {
  void pay(double amount) {
    print("Payment done using JazzCash: amount: $amount, amount charged: 0 rs");
  }
}

class EP extends PaymentMethod {
  void pay(double amount) {
    print("Payment done using EasyPisa: amount: $amount, amount charged: 0 rs");
  }
}

class CC extends PaymentMethod {
  void pay(double amount) {
    double fee = amount * 2.5 / 100;
    double finalAmount = amount + fee;
    print(
      "Payment done using CreditCard: amount: $amount, fee: $fee rs, Final Amount Charged: $finalAmount rs",
    );
  }
}

class Order {
  int oId;
  double amount;
  PaymentMethod pM;
  Order(this.oId, this.amount, this.pM);
}
