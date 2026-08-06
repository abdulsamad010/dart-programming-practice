//Use nullable and non-nullable variables and safely handle null values.

import 'dart:io';

void main() {
  int nonNullAble;
  int? nullAble;

  print("Enter value");
  nonNullAble = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  nullAble = fun(nonNullAble);

  if (nullAble != null) {
    print("$nullAble");
  } else {
    nullAble = nonNullAble;
    print("$nullAble");
  }
}

int? fun(int nonNullAble) {
  if (nonNullAble == 10) {
    return 100;
  } else {
    return null;
  }
}
