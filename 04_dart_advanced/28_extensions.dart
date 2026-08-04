
  extension NumberExtension on int {
  bool isEvenNumber() {
    return this % 2 == 0;
  }
}

void main() {
  int number = 10;

  print(number.isEvenNumber());
}

