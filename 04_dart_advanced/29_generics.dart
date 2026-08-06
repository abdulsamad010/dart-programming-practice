// Create a generic function that prints elements of any type of list.

void main() {
  List<int> intList = [1, 2, 3, 4, 4, 5, 6];
  List<String> strList = ["Abdul Samad", "new", "batch"];

  print("Integer List:");
  genericFun(intList);

  print("String List:");
  genericFun(strList);
}

void genericFun<T>(List<T> list) {
  print(list);
}
