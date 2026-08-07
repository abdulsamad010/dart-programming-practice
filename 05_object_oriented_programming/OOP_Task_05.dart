void main() {
  ShapeCalculator calc = ShapeCalculator();

  calc.addShape(50.0, "circle");
  calc.addShape(75.5, "rectangle");
  calc.addShape(35.2, "triangle");

  calc.totalArea();
  calc.largesShape();
}

abstract class Shape {
  String name;
  double area;
  Shape(this.name, this.area);
  double getArea();
  double getPerimeter();
}

class Circle extends Shape {
  Circle(super.name, super.area);
  @override
  double getArea() {
    return area;
  }

  @override
  double getPerimeter() {
    return area * 0.092903;
  }
}

class Triangle extends Shape {
  Triangle(super.name, super.area);
  @override
  double getArea() {
    return area;
  }

  @override
  double getPerimeter() {
    return area * 0.092903;
  }
}

class Rectangle extends Shape {
  Rectangle(super.name, super.area);
  @override
  double getArea() {
    return area;
  }

  @override
  double getPerimeter() {
    return area * 0.092903;
  }
}

class ShapeCalculator {
  List<Shape> l1 = [];

  void addShape(double area, String name) {
    if (name == 'circle') {
      l1.add(Circle(name, area));
    } else if (name == 'rectangle') {
      l1.add(Rectangle(name, area));
    } else if (name == 'triangle') {
      l1.add(Triangle(name, area));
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
      if (l1[i].area > largest) {
        largest = l1[i].area;
        index = i;
      }
    }
    print("largest area: $largest, and name: ${l1[index].name}");
  }
}
