void main() {
  Doctor doc = Doctor("Cardiologist", "DAbdul Samad", 45);
  Patient pat = Patient([], "Nasir", 30);

  doc.consult(pat);

  print(pat.medHis);
}

class Person {
  String name;
  int age;
  Person(this.name, this.age);
}

class Doctor extends Person {
  String spec;
  Doctor(this.spec, super.name, super.age);

  void consult(Patient p) {
    p.addRecord("Patient consulted by Dr. $name");
  }
}

class Patient extends Person {
  List<String> medHis;
  Patient(this.medHis, super.name, super.age);

  void addRecord(String record) {
    medHis.add(record);
  }
}
