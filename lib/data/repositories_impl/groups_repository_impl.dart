import 'package:smart_counter/data/datasources/local_datasource.dart';
import 'package:smart_counter/data/models/group_model.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/groups_repository.dart';
import 'package:smart_counter/objectbox.g.dart';

class GroupsRepositoryImpl implements GroupsRepository {
  final LocalDatasource<GroupModel> _localDatasource;

  GroupsRepositoryImpl({required LocalDatasource<GroupModel> localDatasource})
    : _localDatasource = localDatasource;

  @override
  Group add(Group group) {
    return _localDatasource
        .add(GroupModel.fromEntity(group))
        .toEntity(includeFlows: true);
  }

  @override
  bool delete(Group group) {
    return _localDatasource.remove(group.id!);
  }

  @override
  List<Group> getAll() {
    final query = _localDatasource.box
        .query()
        .order(GroupModel_.sortOrder)
        .build();
    return query.find().map((e) => e.toEntity(includeFlows: true)).toList();
  }

  @override
  Group? getById(int id) {
    return _localDatasource.getById(id)?.toEntity();
  }

  @override
  Group update(Group group) {
    return _localDatasource.update(GroupModel.fromEntity(group)).toEntity();
  }
}
