//use Future.delayed() with async and await.
void main() async {
  int val = await fun();
  print(val);
}

Future<int> fun() async {
  await Future.delayed(Duration(seconds: 5));
  return 10;
}
