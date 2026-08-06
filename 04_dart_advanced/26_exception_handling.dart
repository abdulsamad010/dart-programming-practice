//Handle invalid user input using try, and catch.
import 'dart:io';

void main() {
  List<int> list = [1, 2, 3, 4];

  print("Enter list index between 0 to 3");
  int i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  try {
    print(list[i]);
  } catch (e) {
    print("exception: $e");
  }
}
