//Add, remove, and check elements in a set.
void main() {
  Set<int> a = {2, 2, 4, 4, 3, 2, 7, 54, 32, 5, 6, 7, 4};

  print(a.add(12));
  print(a.remove(2));
  print(a.contains(7));

  print("$a");
}
