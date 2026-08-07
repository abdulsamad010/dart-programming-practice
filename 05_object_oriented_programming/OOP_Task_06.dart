void main() {
  Student student1 = Student("Abdul Samad", 101, [85, 90, 78]);
  print(student1.getAverage());
  student1.getGrade();

  Student student2 = Student.transfer("saad", 102);
  student2.addMarks(55);
  student2.addMarks(62);
  student2.addMarks(48);
  print(student2.getAverage());
  student2.getGrade();
  print(student2.isTransfer);
}

class Student {
  String name;
  int roll;
  List<int> marks = [];
  bool isTransfer;

  Student(this.name, this.roll, this.marks, {this.isTransfer = false});
  Student.transfer(this.name, this.roll, {this.isTransfer = true});

  void addMarks(int m) {
    marks.add(m);
  }

  double getAverage() {
    if (marks.isEmpty) {
      return 0;
    }
    int t = 0, c = 0;
    for (int i = 0; i < marks.length; i++) {
      t = marks[i] + t;
      c++;
    }
    return t / c;
  }

  void getGrade() {
    double avg = getAverage();
    switch (avg) {
      case < 50:
        print("F Grade");
        break;
      case >= 50 && < 60:
        print("D Grade");
        break;
      case >= 60 && < 70:
        print("C Grade");
        break;
      case >= 70 && < 80:
        print("B Grade");
        break;
      case >= 80:
        print("A Grade");
        break;
    }
  }
}
