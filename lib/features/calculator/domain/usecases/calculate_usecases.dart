import '../entities/calculator_state.dart';
import '../entities/operation.dart';
import '../repositories/calculator_repository.dart';
import 'number_formatter.dart';

const _error = CalculatorState(display: 'Ошибка', isError: true);

class ChooseOperation {
  ChooseOperation(this._repository);
  final CalculatorRepository _repository;

  CalculatorState call(CalculatorState s, Operation op) {
    if (s.isError) return s;
    var left = s.value;

    // Цепочка операций: 2 + 3 × ... → сначала считаем 2 + 3
    if (s.pendingOperation != null && !s.overwrite) {
      try {
        left = _repository.evaluate(s.accumulator ?? 0, s.value, s.pendingOperation!);
      } on ArgumentError {
        return _error;
      }
    }
    return CalculatorState(
      display: formatNumber(left),
      accumulator: left,
      pendingOperation: op,
      overwrite: true,
    );
  }
}

class Calculate {
  Calculate(this._repository);
  final CalculatorRepository _repository;

  CalculatorState call(CalculatorState s) {
    final op = s.pendingOperation;
    if (s.isError || op == null) return s;
    try {
      final result = _repository.evaluate(s.accumulator ?? 0, s.value, op);
      return CalculatorState(display: formatNumber(result));
    } on ArgumentError {
      return _error;
    }
  }
}
