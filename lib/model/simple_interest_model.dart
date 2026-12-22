
class SimpleInterestModel {
  final double principal;
  final double rate;
  final double time;

  SimpleInterestModel({
    required this.principal,
    required this.rate,
    required this.time,
  });

  double calculateInterest() {
    return (principal * rate * time) / 100;
  }
}
