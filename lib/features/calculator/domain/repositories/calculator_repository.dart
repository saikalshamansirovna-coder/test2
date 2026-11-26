import '../entities/operation.dart';

abstract interface class CalculatorRepository {
  /// Бросает [ArgumentError] при делении на ноль.
  double evaluate(double left, double right, Operation operation);
}
