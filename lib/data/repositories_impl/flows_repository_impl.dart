import 'package:smart_counter/data/datasources/local_datasource.dart';
import 'package:smart_counter/data/models/flow_model.dart';
import 'package:smart_counter/data/models/group_model.dart';
import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/repositories/flows_repository.dart';

class FlowsRepositoryImpl implements FlowsRepository {
  final LocalDatasource<FlowModel> _localDatasource;

  FlowsRepositoryImpl({required LocalDatasource<FlowModel> localDatasource})
    : _localDatasource = localDatasource;

  @override
  Flow add(Flow flow) {
    final flowModel = FlowModel.fromEntity(flow);
    flowModel.group.target = GroupModel.fromEntity(flow.group!);
    return _localDatasource.add(flowModel).toEntity(includeCounters: true);
  }

  @override
  bool delete(Flow flow) {
    return _localDatasource.remove(flow.id!);
  }

  @override
  List<Flow> getAll() {
    return _localDatasource.getAll().map((e) => e.toEntity()).toList();
  }

  @override
  Flow? getById(int id) {
    return _localDatasource.getById(id)?.toEntity();
  }

  @override
  Flow update(Flow flow) {
    final flowModel = FlowModel.fromEntity(flow);
    if (flow.group != null) {
      flowModel.group.target = GroupModel.fromEntity(flow.group!);
    }
    return _localDatasource.update(flowModel).toEntity(includeCounters: true);
  }
}
