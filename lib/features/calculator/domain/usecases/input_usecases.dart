import '../entities/calculator_state.dart';
import 'number_formatter.dart';

const _maxDigits = 9;

class InputDigit {
  CalculatorState call(CalculatorState s, String digit) {
    if (s.isError) return CalculatorState(display: digit, overwrite: false);
    if (s.overwrite) {
      return CalculatorState(
        display: digit,
        accumulator: s.accumulator,
        pendingOperation: s.pendingOperation,
        overwrite: false,
      );
    }
    final digits = s.display.replaceAll(RegExp(r'[-.]'), '');
    if (digits.length >= _maxDigits) return s;
    final next = s.display == '0'
        ? digit
        : s.display == '-0'
            ? '-$digit'
            : s.display + digit;
    return CalculatorState(
      display: next,
      accumulator: s.accumulator,
      pendingOperation: s.pendingOperation,
      overwrite: false,
    );
  }
}

class InputDecimal {
  CalculatorState call(CalculatorState s) {
    if (s.isError || s.overwrite) {
      return CalculatorState(
        display: '0.',
        accumulator: s.isError ? null : s.accumulator,
        pendingOperation: s.isError ? null : s.pendingOperation,
        overwrite: false,
      );
    }
    if (s.display.contains('.')) return s;
    return CalculatorState(
      display: '${s.display}.',
      accumulator: s.accumulator,
      pendingOperation: s.pendingOperation,
      overwrite: false,
    );
  }
}

class ToggleSign {
  CalculatorState call(CalculatorState s) {
    if (s.isError) return s;
    final next =
        s.display.startsWith('-') ? s.display.substring(1) : '-${s.display}';
    return CalculatorState(
      display: next == '-0' && s.overwrite ? '0' : next,
      accumulator: s.accumulator,
      pendingOperation: s.pendingOperation,
      overwrite: s.overwrite,
    );
  }
}

class Percent {
  CalculatorState call(CalculatorState s) {
    if (s.isError) return s;
    return CalculatorState(
      display: formatNumber(s.value / 100),
      accumulator: s.accumulator,
      pendingOperation: s.pendingOperation,
      overwrite: true,
    );
  }
}

class ClearAll {
  CalculatorState call() => const CalculatorState.initial();
}
