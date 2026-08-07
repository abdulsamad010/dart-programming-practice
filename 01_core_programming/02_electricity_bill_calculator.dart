//Calculate the total electricity bill based on units consumed and different catagories.
import 'dart:io';

void main() {
  print("Bill Calculator");

  int unit_rate, total_units, total_bill;

  print("Enter Total Units Consumed:");
  total_units = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (total_units <= 100) {
    unit_rate = 10;
  } else if (total_units > 100 && total_units <= 200) {
    unit_rate = 15;
  } else {
    unit_rate = 20;
  }

  total_bill = unit_rate * total_units;
  print("Total Bill Is: $total_bill");
}
