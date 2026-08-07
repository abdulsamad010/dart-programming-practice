import 'dart:math';

void main() {
  ShapeCalculator calc = ShapeCalculator();

  calc.addShape("circle", 5.0, 0);
  calc.addShape("rectangle", 10.0, 7.0);
  calc.addShape("triangle", 6.0, 4.0);

  calc.totalArea();
  calc.largesShape();
}

abstract class Shape {
  String name;
  Shape(this.name);
  double getArea();
  double getPerimeter();
}

class Circle extends Shape {
  double radius;
  Circle(super.name, this.radius);
  @override
  double getArea() {
    return 3.14159 * radius * radius;
  }

  @override
  double getPerimeter() {
    return 2 * 3.14159 * radius;
  }
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(super.name, this.width, this.height);
  @override
  double getArea() {
    return width * height;
  }

  @override
  double getPerimeter() {
    return 2 * (width + height);
  }
}

class Triangle extends Shape {
  double base, height;
  Triangle(super.name, this.base, this.height);
  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  double getPerimeter() {
    double hyp = sqrt(base * base + height * height);
    return base + height + hyp;
  }
}

class ShapeCalculator {
  List<Shape> l1 = [];

  void addShape(String name, double d1, double d2) {
    if (name == 'circle') {
      l1.add(Circle(name, d1));
    } else if (name == 'rectangle') {
      l1.add(Rectangle(name, d1, d2));
    } else if (name == 'triangle') {
      l1.add(Triangle(name, d1, d2));
    }
  }

  void totalArea() {
    double total = 0;
    for (int i = 0; i < l1.length; i++) {
      total = total + l1[i].getArea();
    }
    print("total area: $total");
  }

  void largesShape() {
    double largest = 0;
    int index = 0;
    for (int i = 0; i < l1.length; i++) {
      if (l1[i].getArea() > largest) {
        largest = l1[i].getArea();
        index = i;
      }
    }
    print("largest area: $largest, and name: ${l1[index].name}");
  }
}