void main() {
  List<int> list = [2, 1, 4, 56, 54, 33, 99, 1];
  avg(list);
}

void avg(List<int> list) {
  double a = 0;
  for (int i = 0; i < list.length; i++) {
    a = a + list[i];
  }
  print(a / list.length);
}
