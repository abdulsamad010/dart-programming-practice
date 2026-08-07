//Perform basic arithmetic operations using separate functions for each operation.

import "dart:io";

void main() {
  int i = 1;
  int n1 = 55, n2 = 44;
  while (i != 0) {
    print("Enter 1 for add, 2 for sub, 0 for exit");
    i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    if (i == 1) {
      print("addition: ${add(n1, n2)}");
    } else if (i == 2) {
      print("subtraction: ${sub(n1, n2)}");
    }
  }
}

int add(int n1, int n2) {
  return n1 + n2;
}

int sub(int n1, int n2) {
  return n1 - n2;
}
