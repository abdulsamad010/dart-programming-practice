//Search a value in a map and display any value from map using key.
void main() {
  Map<int,String> map;
  map={
    1:"umair",
    3:"mahran",
    9:"sohail"
  };

  print(map.containsValue("umair"));
  print(map.containsValue("Nadir"));

  print(map[3]);
}
