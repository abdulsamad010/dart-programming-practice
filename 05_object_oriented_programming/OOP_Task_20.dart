import 'dart:io';

void main() {
  School school = School(Branch.main);
  int choice = -1;

  while (choice != 0) {
    print(
      "\n1. Add Teacher\n2. Add Student\n3. Add Subject\n4. Teacher Report\n5. Student Report\n0. Exit",
    );
    stdout.write("Enter choice: ");
    choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        stdout.write("Enter Teacher Name: ");
        String name = stdin.readLineSync()!;
        stdout.write("Enter Subject: ");
        String subj = stdin.readLineSync()!;
        stdout.write("Enter ID: ");
        int id = int.parse(stdin.readLineSync()!);
        school.assign(Teacher(name, subj, id));
        break;

      case 2:
        stdout.write("Enter Student Name: ");
        String name = stdin.readLineSync()!;
        stdout.write("Enter Subject: ");
        String subj = stdin.readLineSync()!;
        stdout.write("Enter ID: ");
        int id = int.parse(stdin.readLineSync()!);
        school.enroll(Student(name, subj, id));
        break;

      case 3:
        stdout.write("Enter Subject Name: ");
        String name = stdin.readLineSync()!;
        stdout.write("Enter Credit Hours: ");
        int ch = int.parse(stdin.readLineSync()!);
        school.subject(Subject(name, ch));
        break;

      case 4:
        school.showBranch();
        for (var i = 0; i < school.t.length; i++) {
          school.report(school.t[i]);
        }
        break;

      case 5:
        school.showBranch();
        for (var i = 0; i < school.s.length; i++) {
          school.report(school.s[i]);
        }
        break;
    }
  }
}

mixin Printable {
  void printMsg(String msg) {
    print(msg);
  }
}

class Person {
  String _name, _subj;
  int _pid;
  Person(this._name, this._subj, this._pid);

  String getName() => _name;
  String getSubj() => _subj;
  int getPid() => _pid;

  void gR() {
    print("person");
  }
}

class Teacher extends Person {
  Teacher(super.name, super.subj, super.pid);

  TR sR = TR();
  @override
  void gR() {
    sR.generate(getName(), getSubj(), getPid());
  }
}

class Student extends Person {
  Student(super.name, super.subj, super.pid);

  SR tR = SR();
  @override
  void gR() {
    tR.generate(getName(), getSubj(), getPid());
  }
}

class Subject {
  String name;
  int cH;
  Subject(this.name, this.cH);
}

class School with Printable {
  Branch _b;
  List<Teacher> t = [];
  List<Student> s = [];
  List<Subject> sub = [];

  School(this._b);

  void assign(Teacher tec) {
    t.add(tec);
    printMsg("Teacher added at $_b Branch");
  }

  void enroll(Student stu) {
    s.add(stu);
    printMsg("Student added at $_b Branch");
  }

  void subject(Subject sbu) {
    sub.add(sbu);
    printMsg("Subject added at $_b Branch");
  }

  void report(dynamic d) {
    d.gR();
  }

  void showBranch() {
    switch (_b) {
      case Branch.main:
        print("Main Branch");
        break;
      case Branch.other:
        print("Other Branch");
        break;
    }
  }
}

abstract class ReportGenerator {
  void generate(String name, String subj, int pid);
}

class SR implements ReportGenerator {
  @override
  void generate(String name, String subj, int pid) {
    print("Student Report: $name, $subj, $pid");
  }
}

class TR implements ReportGenerator {
  @override
  void generate(String name, String subj, int pid) {
    print("Teacher Report: $name, $subj, $pid");
  }
}

enum Branch { main, other }
