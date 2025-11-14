import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/repositories/add_histories_repository.dart';

class DeleteAddHistoryUsecase {
  final AddHistoriesRepository _repository;

  DeleteAddHistoryUsecase({required AddHistoriesRepository repository})
    : _repository = repository;

  bool call(AddHistory addHistory) {
    return _repository.delete(addHistory);
  }
}
