//Create a program to calculate an employee's net salary after adding allowances and deducting tax.

import "dart:io";
void main(){

    print("Salary Calculator");

    int salary,allowance,tax,net_salary;

    print("Enter Basic Salary:");
    salary=int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    print("Enter Total Allowances:");
    allowance=int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    print("Enter Taxes Taxes:");
    tax=int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    
    net_salary=(salary+allowance)-tax;
    print("Net Salary Is: $net_salary");
}