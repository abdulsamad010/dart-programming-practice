void main() {
  List<int> marks = [90, 70, 87, 44, 77, 19, 33, 49, 66, 65];
  List<String> grades = ["A", "B", "C", "F"];
  int a = 0, b = 0, c = 0, f = 0;

  for (int i = 0; i < marks.length; i++) {
    if (marks[i] < 50) {
      print("Grade: ${grades[3]}");
      f++;
    } else if (marks[i] >= 50 && marks[i] <= 60) {
      print("Grade: ${grades[2]}");
      c++;
    } else if (marks[i] >= 60 && marks[i] <= 70) {
      print("Grade: ${grades[1]}");
      b++;
    } else {
      print("Grade: ${grades[0]}");
      a++;
    }
  }
  print("Final Results");
  print(
    "Grades:\n A: $a students\n B: $b students\n C: $c students\n F: $f students",
  );
}
