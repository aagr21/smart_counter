import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/repositories/counters_repository.dart';

class UpdateCounterUsecase {
  final CountersRepository _repository;

  UpdateCounterUsecase({required CountersRepository repository})
    : _repository = repository;

  Counter call(Counter counter) {
    return _repository.update(counter);
  }
}
