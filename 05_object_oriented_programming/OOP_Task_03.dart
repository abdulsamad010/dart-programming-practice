void main() {
  PayrollSystem payroll = PayrollSystem();

  payroll.addFullTimeEmp("Abdul Samad", 101, 50000);
  payroll.addFullTimeEmp("Saad", 102, 60000);

  payroll.addPartTimeEmp("Nasir", 103, 40);
  payroll.addPartTimeEmp("Ansar", 104, 25);

  payroll.printAllSalaries();
}

abstract class Employee {
  String name;
  int id;

  Employee(this.name, this.id);

  void calculateSalery();
}

class FullTimeEmployee extends Employee {
  int salery;
  FullTimeEmployee(super.name, super.id, this.salery);

  @override
  void calculateSalery() {
    print("total salery: $salery");
  }
}

class PartTimeEmployee extends Employee {
  int hoursWorked;
  PartTimeEmployee(super.name, super.id, this.hoursWorked);
  int hourlyRate = 1000;

  @override
  void calculateSalery() {
    int salery = hourlyRate * hoursWorked;
    print("total Salery: $salery");
  }
}

class PayrollSystem {
  List<Employee> emp = [];

  void addFullTimeEmp(String name, int id, int salery) {
    emp.add(FullTimeEmployee(name, id, salery));
  }

  void addPartTimeEmp(String name, int id, int hoursWorked) {
    emp.add(PartTimeEmployee(name, id, hoursWorked));
  }

  void printAllSalaries() {
    for (int i = 0; i < emp.length; i++) {
      emp[i].calculateSalery();
    }
  }
}
