import 'package:smart_counter/data/datasources/local_datasource.dart';
import 'package:smart_counter/data/models/counter_model.dart';
import 'package:smart_counter/data/models/flow_model.dart';
import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/repositories/counters_repository.dart';
import 'package:smart_counter/objectbox.g.dart';

class CountersRepositoryImpl implements CountersRepository {
  final LocalDatasource<CounterModel> _localDatasource;

  CountersRepositoryImpl({
    required LocalDatasource<CounterModel> localDatasource,
  }) : _localDatasource = localDatasource;

  @override
  Counter add(Counter counter) {
    final counterModel = CounterModel.fromEntity(counter);
    counterModel.flow.target = FlowModel.fromEntity(counter.flow!);
    return _localDatasource.add(counterModel).toEntity(includeFlow: true);
  }

  @override
  bool delete(Counter counter) {
    return _localDatasource.remove(counter.id!);
  }

  @override
  List<Counter> getAll() {
    final query = _localDatasource.box
        .query()
        .order(CounterModel_.sortOrder)
        .build();
    return query.find().map((e) => e.toEntity()).toList();
  }

  @override
  Counter? getById(int id) {
    return _localDatasource.getById(id)?.toEntity();
  }

  @override
  Counter update(Counter counter) {
    final counterModel = CounterModel.fromEntity(counter);
    if (counter.flow != null) {
      counterModel.flow.target = FlowModel.fromEntity(counter.flow!);
    }
    return _localDatasource.update(counterModel).toEntity();
  }
}
