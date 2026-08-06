//update, and remove key-value pairs from a map.
void main() {
  Map<String, List<int>> map = {
    "Abdul Samad": [44, 88, 77, 55],
    "Abdullah": [33, 55, 66, 90],
  };

  operations(map);
}

void operations(Map<String, List<int>> map1) {
  map1["Hassan"] = [55, 90, 78, 84];

  map1.remove("Abdullah");

  print(map1);
}
