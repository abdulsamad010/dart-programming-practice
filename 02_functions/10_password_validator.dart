//Create a function that validates a password based on simple rules.
import "dart:io";
void main(){
  print("enter password");
  int pass=int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  validate(pass);
}

void validate(int pass){
  if(pass==1234){
    print("Login Successful");
  }else{
    print("login failed");
  }
}