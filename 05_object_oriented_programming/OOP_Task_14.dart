void main() {
  Dog dog = Dog("Shepherd", "Black", "Buddy", 3);
  Cat cat = Cat("Yes", "White", "Whiskers", 2);
  Bird bird = Bird(25, "Sky", 1);

  Shelter shelter = Shelter([dog, cat, bird]);
  shelter.feedAll();
}

class Animal {
  var name, age;
  Animal(this.name, this.age);
  void makeSound() {
    print("make Sound");
  }
}

class Mammal extends Animal {
  String furColor;
  Mammal(this.furColor, super.name, super.age);
  void printColor() {
    print("Mammal has fur color: $furColor");
  }
}

class Dog extends Mammal {
  String breed;
  Dog(this.breed, super.furColor, super.name, super.age);
  @override
  void makeSound() {
    print("Dog make sound: $breed");
  }
}

class Cat extends Mammal {
  String isIndoor;
  Cat(this.isIndoor, super.furColor, super.name, super.age);
  @override
  void makeSound() {
    print("Cat make sound: $isIndoor");
  }
}

class Bird extends Animal {
  int wingSpan;
  Bird(this.wingSpan, super.name, super.age);
  @override
  void makeSound() {
    print("Bird make sound: $wingSpan");
  }
}

class Shelter {
  List<Animal> a = [];
  Shelter(this.a);
  void feedAll() {
    for (int i = 0; i < a.length; i++) {
      a[i].makeSound();
    }
  }
}
