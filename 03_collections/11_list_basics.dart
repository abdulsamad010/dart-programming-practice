//Create a list of 10 numbers and display odd elements.

void main() {
  List<int> num = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  int i = 0;
  while (i < num.length) {
    if (num[i] % 2 != 0) {
      print(num[i]);
    }
    i++;
  }
}
