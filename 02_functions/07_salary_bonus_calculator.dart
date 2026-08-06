//Calculate an employee's final salary after applying a bonus using functions.
void main() {
  int sal = 10000, bonous = 2000;
  int t_sal = bonousSal(sal, bonous);
  print("total Salery: $t_sal");
}

int bonousSal(int sal, int bonous) {
  return sal + bonous;
}
