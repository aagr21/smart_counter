import 'package:smart_counter/data/datasources/local_datasource.dart';
import 'package:smart_counter/data/models/add_history_model.dart';
import 'package:smart_counter/data/models/counter_model.dart';
import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/repositories/add_histories_repository.dart';
import 'package:smart_counter/objectbox.g.dart';

class AddHistoriesRepositoryImpl implements AddHistoriesRepository {
  final LocalDatasource<AddHistoryModel> _localDatasource;

  AddHistoriesRepositoryImpl({
    required LocalDatasource<AddHistoryModel> localDatasource,
  }) : _localDatasource = localDatasource;

  @override
  AddHistory add(AddHistory addHistory) {
    final addHistoryModel = AddHistoryModel.fromEntity(addHistory);
    addHistoryModel.counter.target = CounterModel.fromEntity(
      addHistory.counter!,
    );
    return _localDatasource.add(addHistoryModel).toEntity(includeCounter: true);
  }

  @override
  bool delete(AddHistory addHistory) {
    return _localDatasource.remove(addHistory.id!);
  }

  @override
  List<AddHistory> getAll() {
    final query = _localDatasource.box
        .query()
        .order(AddHistoryModel_.createdAt)
        .build();
    return query.find().map((e) => e.toEntity()).toList();
  }

  @override
  AddHistory? getById(int id) {
    return _localDatasource.getById(id)?.toEntity();
  }

  @override
  AddHistory update(AddHistory addHistory) {
    final addHistoryModel = AddHistoryModel.fromEntity(addHistory);
    if (addHistory.counter != null) {
      addHistoryModel.counter.target = CounterModel.fromEntity(
        addHistory.counter!,
      );
    }
    return _localDatasource.update(addHistoryModel).toEntity();
  }
}
