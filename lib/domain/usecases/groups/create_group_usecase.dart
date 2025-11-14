import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/groups_repository.dart';

class CreateGroupUsecase {
  final GroupsRepository _repository;

  CreateGroupUsecase({required GroupsRepository repository})
    : _repository = repository;

  Group call(Group group) {
    return _repository.add(group);
  }
}
