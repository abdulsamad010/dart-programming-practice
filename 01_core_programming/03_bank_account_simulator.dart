//Create a program that allows a user to deposit, withdraw, and check their account balance.
import 'dart:io';

void main() {
  int balance = 0, deposit = 0, widraw = 0, i = 1;

  while (i != 0) {
    print("Select: 1 For Balance, 2 For Deposit, 3 For widraw, 0 To Exit");
    i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (i) {
      case 1:
        print("your Balance is: $balance");
        break;

      case 2:
        print("enter ammount to deposit:");
        deposit = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        balance = balance + deposit;
        print("operation successful");
        break;

      case 3:
        print("enter ammount to widraw:");
        widraw = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

        if (balance >= widraw) {
          balance = balance - widraw;
          print("operation successful");
        } else {
          print("you have not enough balance!!");
        }

        break;

      default:
        print("invalid input!! try again");
    }
  }
}
