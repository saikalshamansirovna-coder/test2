import '../../domain/entities/operation.dart';

class CalculatorLocalDataSource {
  double compute(double a, double b, Operation op) {
    switch (op) {
      case Operation.add:
        return a + b;
      case Operation.subtract:
        return a - b;
      case Operation.multiply:
        return a * b;
      case Operation.divide:
        if (b == 0) throw ArgumentError('Division by zero');
        return a / b;
    }
  }
}
