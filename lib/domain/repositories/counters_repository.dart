import 'package:smart_counter/domain/entities/counter.dart';

abstract class CountersRepository {
  List<Counter> getAll();
  Counter? getById(int id);
  Counter add(Counter counter);
  bool delete(Counter counter);
  Counter update(Counter counter);
}
