import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/repositories/flows_repository.dart';

class UpdateFlowUsecase {
  final FlowsRepository _repository;

  UpdateFlowUsecase({required FlowsRepository repository})
    : _repository = repository;

  Flow call(Flow flow) {
    return _repository.update(flow);
  }
}
