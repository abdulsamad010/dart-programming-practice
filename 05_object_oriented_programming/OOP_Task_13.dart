void main() {
  Course c = Course("CS101", "Programming", 3);
  Student s1 = Student("Ali", 1);
  Student s2 = Student("Ahmed", 2);
  Student s3 = Student("Asad", 3);
  Student s4 = Student("Bilal", 4);

  EnrollmentSystem sys = EnrollmentSystem();

  sys.enroll(s1, c);
  sys.enroll(s2, c);
  sys.enroll(s3, c);
  sys.enroll(s4, c);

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
  Map<String, List<Student>> enrollments = {};

  void enroll(Student s, Course c) {
    enrollments.putIfAbsent(c.code, () => []);
    if (enrollments[c.code]!.length < c.maxSeats) {
      enrollments[c.code]!.add(s);
      print("Student Enrolled");
    } else {
      print("Enrollment failed, seates fulled");
    }
  }

  void drop(Student s, Course c) {
    if (enrollments[c.code]?.remove(s) ?? false) {
      print("Student unenrolled");
    }
  }
}