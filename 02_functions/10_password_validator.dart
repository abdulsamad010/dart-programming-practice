//Create a function that validates a password based on simple rules.
import "dart:io";

void main() {
  print("enter password");
  String pass = stdin.readLineSync() ?? '';
  validate(pass);
}

void validate(String pass) {
  if (!(pass.trim().length < 2) && pass.contains("@")) {
    print("Strong Password");
  } else {
    print("Weak Password");
  }
}
