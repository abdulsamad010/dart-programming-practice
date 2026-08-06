void main() {
  List<int> cars = [100, 66, 130];
  List<String> name = track(cars);
  print("speeds: 100, 66, 130, results: $name");
}

List<String> track(List<int> cars) {
  List<String> speed = [];
  for (int i = 0; i < cars.length; i++) {
    if (cars[i] < 100) {
      speed.add("slow");
    } else if (cars[i] >= 100 && cars[i] <= 120) {
      speed.add("medium");
    } else {
      speed.add("very fast");
    }
  }
  return speed;
}
