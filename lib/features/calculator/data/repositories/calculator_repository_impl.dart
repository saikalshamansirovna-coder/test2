import '../../domain/entities/operation.dart';
import '../../domain/repositories/calculator_repository.dart';
import '../datasources/calculator_local_datasource.dart';

class CalculatorRepositoryImpl implements CalculatorRepository {
  CalculatorRepositoryImpl(this._dataSource);
  final CalculatorLocalDataSource _dataSource;

  @override
  double evaluate(double left, double right, Operation operation) =>
      _dataSource.compute(left, right, operation);
}
