import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/calculator_local_datasource.dart';
import '../../data/repositories/calculator_repository_impl.dart';
import '../../domain/entities/calculator_state.dart';
import '../../domain/entities/operation.dart';
import '../../domain/repositories/calculator_repository.dart';
import '../../domain/usecases/calculate_usecases.dart';
import '../../domain/usecases/input_usecases.dart';

// --- DI ---
final calculatorRepositoryProvider = Provider<CalculatorRepository>(
  (ref) => CalculatorRepositoryImpl(CalculatorLocalDataSource()),
);

final _inputDigitProvider = Provider((ref) => InputDigit());
final _inputDecimalProvider = Provider((ref) => InputDecimal());
final _toggleSignProvider = Provider((ref) => ToggleSign());
final _percentProvider = Provider((ref) => Percent());
final _clearProvider = Provider((ref) => ClearAll());
final _chooseOperationProvider =
    Provider((ref) => ChooseOperation(ref.watch(calculatorRepositoryProvider)));
final _calculateProvider =
    Provider((ref) => Calculate(ref.watch(calculatorRepositoryProvider)));

// --- State ---
final calculatorProvider =
    NotifierProvider<CalculatorNotifier, CalculatorState>(CalculatorNotifier.new);

class CalculatorNotifier extends Notifier<CalculatorState> {
  @override
  CalculatorState build() => const CalculatorState.initial();

  void digit(String d) => state = ref.read(_inputDigitProvider)(state, d);
  void decimal() => state = ref.read(_inputDecimalProvider)(state);
  void toggleSign() => state = ref.read(_toggleSignProvider)(state);
  void percent() => state = ref.read(_percentProvider)(state);
  void clear() => state = ref.read(_clearProvider)();
  void operation(Operation op) =>
      state = ref.read(_chooseOperationProvider)(state, op);
  void equals() => state = ref.read(_calculateProvider)(state);
}
