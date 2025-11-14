import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/groups_repository.dart';

class GetGroupsUsecase {
  final GroupsRepository _repository;

  GetGroupsUsecase({required GroupsRepository repository})
    : _repository = repository;

  List<Group> call() {
    return _repository.getAll();
  }
}
