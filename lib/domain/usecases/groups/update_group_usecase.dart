import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/groups_repository.dart';

class UpdateGroupUsecase {
  final GroupsRepository _repository;

  UpdateGroupUsecase({required GroupsRepository repository})
    : _repository = repository;

  Group call(Group group) {
    return _repository.update(group);
  }
}
