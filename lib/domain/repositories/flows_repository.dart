import 'package:smart_counter/domain/entities/flow.dart';

abstract class FlowsRepository {
  List<Flow> getAll();
  Flow? getById(int id);
  Flow add(Flow flow);
  bool delete(Flow flow);
  Flow update(Flow flow);
}
