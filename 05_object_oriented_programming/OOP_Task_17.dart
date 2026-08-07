void main() {
  BankCard card = BankCard(123456, 50000, 1122);
  Atm atm = Atm();

  atm.checkBal(card, 1122);
  atm.deposit(card, 1122, 10000);
  atm.widraw(card, 1122, 15000);
  atm.changePin(3344, 1122, card);
}

class BankCard {
  int cN, _aB;
  int _pin;
  BankCard(this.cN, this._aB, this._pin);

  int getPin() {
    return _pin;
  }

  int getBal() {
    return _aB;
  }

  void setBalDec(int amount) {
    _aB = _aB - amount;
    print("widraw successful");
  }

  void setBalInc(int amount) {
    _aB = _aB + amount;
    print("Balance added successful");
  }

  void setPin(int nP) {
    _pin = nP;
    print("PIN changed successfully");
  }
}

class Atm {
  void checkBal(BankCard b, int pin) {
    if (pin != b.getPin()) {
      print("Incorrect PIN");
      return;
    }
    print("balance: ${b.getBal()}");
  }

  void widraw(BankCard b, int pin, int amount) {
    if (pin != b.getPin()) {
      print("Incorrect PIN");
      return;
    }
    if (amount <= b.getBal() && amount <= 25000) {
      b.setBalDec(amount);
    } else if (amount > 25000) {
      print("Daily limit exceeded");
    } else if (amount > b.getBal()) {
      print("Insufficient balance");
    } else {
      print("failed");
    }
  }

  void deposit(BankCard b, int pin, int amount) {
    if (pin != b.getPin()) {
      print("Incorrect PIN");
      return;
    }
    b.setBalInc(amount);
  }

  void changePin(int nP, int oP, BankCard b) {
    if (oP == b.getPin()) {
      b.setPin(nP);
    } else {
      print("Incorrect old PIN");
    }
  }
}