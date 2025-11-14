import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/repositories/counters_repository.dart';

class CreateCounterUsecase {
  final CountersRepository _repository;

  CreateCounterUsecase({required CountersRepository repository})
    : _repository = repository;

  Counter call(Counter counter) {
    return _repository.add(counter);
  }
}
