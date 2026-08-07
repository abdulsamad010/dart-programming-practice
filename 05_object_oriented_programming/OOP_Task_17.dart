void main() {
  BankCard card = BankCard(123456, 50000, 1122);
  Atm atm = Atm();

  atm.checkBal(card);
  atm.Deposit(card, 10000);
  atm.widraw(card, 15000);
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
  void checkBal(BankCard b) {
    print("balance: ${b.getBal()}");
  }

  void widraw(BankCard b, int amount) {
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

  void Deposit(BankCard b, int amount) {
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
