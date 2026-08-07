void main() {
  StudentRecord s1 = const StudentRecord("Ali", 101, "CS", 3.5);

  StudentRecord s2 = s1.copyWith("SE");

  print("Old Student: ${s1.name}, ${s1.rollNo}, ${s1.dept}, ${s1.cgpa}");
  print("New Student: ${s2.name}, ${s2.rollNo}, ${s2.dept}, ${s2.cgpa}");
}

class StudentRecord{
  final name,rollNo,dept,cgpa;
  const StudentRecord(this.name,this.rollNo,this.dept,this.cgpa);

  StudentRecord copyWith(String department){
    return StudentRecord(
      this.name,
      this.rollNo,
       department,
      this.cgpa,
    );
  }
}
