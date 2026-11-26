import 'operation.dart';

/// Состояние калькулятора (сущность домена).
class CalculatorState {
  const CalculatorState({
    required this.display,
    this.accumulator,
    this.pendingOperation,
    this.overwrite = true,
    this.isError = false,
  });

  const CalculatorState.initial() : this(display: '0');

  /// Сырое значение на экране ('.' как разделитель, без группировки).
  final String display;

  /// Левый операнд.
  final double? accumulator;

  /// Выбранная операция, ожидающая второго операнда.
  final Operation? pendingOperation;

  /// Следующая введённая цифра заменит текущий ввод.
  final bool overwrite;

  final bool isError;

  double get value => double.tryParse(display) ?? 0;
}
