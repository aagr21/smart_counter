import 'package:smart_counter/domain/entities/group.dart';

abstract class GroupsRepository {
  List<Group> getAll();
  Group? getById(int id);
  Group add(Group group);
  bool delete(Group group);
  Group update(Group group);
}
