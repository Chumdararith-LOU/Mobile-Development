import 'dart:math';

abstract class Shape {
  double area();
  String describe();
}

class Circle extends Shape {
  final double r;
  
  Circle(this.r);

  @override
  double area() => pi * r * r;

  @override
  String describe() => 'Circle (r=${r.toInt()}): area = ${area().toStringAsFixed(2)}';
}

class Rectangle extends Shape {
  final double w;
  final double h;

  Rectangle(this.w, this.h);

  @override
  double area() => w * h;

  @override
  String describe() => 'Rectangle (${w.toInt()}x${h.toInt()}): area = ${area().toStringAsFixed(1)}';
}

class Triangle extends Shape {
  final double b;
  final double h;
  
  Triangle(this.b, this.h);

  @override
  double area() => 0.5 * b * h;

  @override
  String describe() => 'Triangle (b=${b.toInt()}, h=${h.toInt()}): area = ${area().toStringAsFixed(1)}';
}

void main() {
  List<Shape> shapes = [
    Circle(5),
    Rectangle(4, 6),
    Triangle(3, 8),
  ];

  for (var shape in shapes) {
    print(shape.describe());
  }
}