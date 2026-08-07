void main() {
  Course c = Course("CS101", "Programming", 2);
  Student s1 = Student("Ali", 1);
  Student s2 = Student("Ahmed", 2);
  Student s3 = Student("Asad", 3);

  EnrollmentSystem sys = EnrollmentSystem();

  sys.enroll(s1, c);
  sys.enroll(s2, c);
  sys.enroll(s3, c);

  sys.drop(s1, c);
}

class Course {
  var code, title, maxSeats;
  Course(this.code, this.title, this.maxSeats);
}

class Student {
  var name, id;
  Student(this.name, this.id);
}

class EnrollmentSystem {
  int students = 0;
  List<Student> sL = [];
  List<Course> cL = [];
  void enroll(Student s, Course c) {
    if (c.maxSeats > students) {
      sL.add(s);
      cL.add(c);
      students++;
      print("Student Enrolled");
    } else {
      print("Enrollment failed, seates fulled");
    }
  }

  void drop(Student s, Course c) {
    for (int i = 0; i < sL.length; i++) {
      if (sL[i] == s) {
        sL.removeAt(i);
        cL.removeAt(i);
        students--;
        print("Student unenrolled");
        break;
      }
    }
  }
}
