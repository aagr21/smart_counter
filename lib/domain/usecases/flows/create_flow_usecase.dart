import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/repositories/flows_repository.dart';

class CreateFlowUsecase {
  final FlowsRepository _repository;

  CreateFlowUsecase({required FlowsRepository repository})
    : _repository = repository;

  Flow call(Flow flow) {
    return _repository.add(flow);
  }
}
