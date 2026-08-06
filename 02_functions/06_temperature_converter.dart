//Convert temperatures from Celsius to Fahrenheit using functions
import "dart:io";

void main() {
  int cel;
  cel = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  fahernheit(cel);
}

void fahernheit(int cel) {
  double fah = (cel * 9 / 5) + 32;
  print("Enter Tempreture in Celsius:");
  print("Fahrenheit: $fah");
}
