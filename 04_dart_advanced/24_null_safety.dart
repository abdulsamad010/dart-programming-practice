//Use nullable and non-nullable variables and safely handle null values.

import 'dart:io';
void main() {
  int nonNullAble;
  int? nullAble;

  print("Enter value");
  nonNullAble=int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if(nullAble!=null){
    print("$nullAble");
  }else{
    nullAble=nonNullAble;
    print("$nullAble");
  }  
}
