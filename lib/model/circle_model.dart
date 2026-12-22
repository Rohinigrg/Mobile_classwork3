
class CircleModel {
  final double radius;

  CircleModel({
    required this.radius,
  });

  double calculateArea() {
    return 3.14 * radius * radius;
  }
}
