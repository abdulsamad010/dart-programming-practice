//Find the elements present in one set but not in the other.
void main() {
  Set<int> s1 = {2, 2, 4, 4, 3, 2, 7, 54, 32, 5, 6, 7, 4};
  Set<int> s2 = {2, 3, 4, 5, 6, 77, 54, 33, 32};
  print(s1.difference(s2));
}
