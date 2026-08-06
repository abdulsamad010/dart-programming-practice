//Find the common elements of two sets.
void main() {
  Set<int> s1 = {2, 2, 4, 4, 3, 2, 7, 54, 32, 5, 6, 7, 4};
  Set<int> s2 = {2, 3, 4, 5, 6, 77, 54, 33, 32};
  intersection(s1, s2);
}

void intersection(Set<int> d1, Set<int> d2) {
  print(d1.intersection(d2));
}
