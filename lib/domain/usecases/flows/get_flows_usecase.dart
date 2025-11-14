import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/repositories/flows_repository.dart';

class GetFlowsUsecase {
  final FlowsRepository _repository;

  GetFlowsUsecase({required FlowsRepository repository})
    : _repository = repository;

  List<Flow> call() {
    return _repository.getAll();
  }
}
