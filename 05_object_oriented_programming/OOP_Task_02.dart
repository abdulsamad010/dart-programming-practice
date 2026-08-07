import 'dart:io';

void main() {
  int i = 1;
  print("Choose Account Type: 1 for Savings, 2 for Current");
  int type = int.tryParse(stdin.readLineSync() ?? '') ?? 1;

  print("Enter balance:");
  int initialBalance = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  BankAccount account;
  if (type == 2) {
    account = CurrentAccount(initialBalance);
  } else {
    account = SavingsAccount(initialBalance);
  }

  while (i != 0) {
    print(
      "1 to deposit, 2 to withdraw, 3 to calculate interest, 4 to show balance, 5 to show history, 0 to exit",
    );
    print("Enter choice:");
    i = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (i == 1) {
      print("Enter amount:");
      int amt = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
      account.deposit(amt);
    } else if (i == 2) {
      print("Enter amount:");
      int amt = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
      account.withdraw(amt);
    } else if (i == 3) {
      account.calculateInterest();
    } else if (i == 4) {
      account.showBalance();
    } else if (i == 5) {
      account.showHistory();
    }
  }
}

abstract class BankAccount {
  int _balance = 0;
  List<String> history = [];

  BankAccount(this._balance);

  int getBalance() {
    return _balance;
  }

  void setBalWithdraw(int amount) {
    _balance = _balance - amount;
  }

  void setBalDeposit(int amount) {
    _balance = _balance + amount;
  }

  void showHistory() {
    print(history);
  }

  void showBalance() {
    print("Balance: Rs. ${getBalance()}");
  }

  void calculateInterest();
  void deposit(int amount);
  void withdraw(int amount);
}

class SavingsAccount extends BankAccount {
  SavingsAccount(super.balance);
  double interest = 0;

  @override
  void calculateInterest() {
    interest = super.getBalance() * 3 / 100;
    print("Interest is: $interest");
    history.add("Interest calculated: Rs. $interest");
  }

  @override
  void deposit(int amount) {
    setBalDeposit(amount);
    print("Amount Deposited");
    history.add("Amount deposited Rs: $amount");
  }

  @override
  void withdraw(int amount) {
    if (amount <= getBalance()) {
      super.setBalWithdraw(amount);
      print("Withdraw successful");
      history.add("Amount withdrawn Rs: $amount");
    } else {
      print("Withdraw failed, not enough balance");
      history.add("Withdraw failed Rs: $amount");
    }
  }
}

class CurrentAccount extends BankAccount {
  CurrentAccount(super.balance);

  @override
  void calculateInterest() {
    print("Interest is 0");
    history.add("Interest calculated: Rs. 0");
  }

  @override
  void deposit(int amount) {
    setBalDeposit(amount);
    print("Amount Deposited");
    history.add("Amount deposited Rs: $amount");
  }

  @override
  void withdraw(int amount) {
    if (getBalance() - amount >= -5000) {
      super.setBalWithdraw(amount);
      print("Withdraw successful");
      history.add("Amount withdrawn Rs: $amount");
    } else {
      print("Withdraw failed, not enough balance");
      history.add("Withdraw failed Rs: $amount");
    }
  }
}
