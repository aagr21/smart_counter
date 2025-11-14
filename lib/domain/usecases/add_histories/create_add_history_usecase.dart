import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/repositories/add_histories_repository.dart';

class CreateAddHistoryUsecase {
  final AddHistoriesRepository _repository;

  CreateAddHistoryUsecase({required AddHistoriesRepository repository})
    : _repository = repository;

  AddHistory call(AddHistory addHistory) {
    return _repository.add(addHistory);
  }
}
