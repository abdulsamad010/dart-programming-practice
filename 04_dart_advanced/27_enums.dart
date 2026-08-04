enum OrderStatus {
  pending,
  shipped,
  delivered,
}

void main() {
  OrderStatus status = OrderStatus.shipped;

  print(status);

  if (status == OrderStatus.shipped) {
    print("Order is shipped.");
  }
}