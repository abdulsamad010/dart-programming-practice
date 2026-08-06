//Perform common string operations like contains, substring, and split.
import "dart:io";

void main() {
  String str = "Abdul Samad";

  stringOperations(str);
}

stringOperations(String str) {
  int i = 1;
  while (i != 0) {
    print("Enter 1 for contains, 2 for subString, 3 for split, 0 for exit");
    i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (i) {
      case (1):
        print(str.contains('A'));
        break;
      case (2):
        print(str.substring(3, 5));
        break;
      case (3):
        print(str.split(' '));
        break;
    }
  }
}
