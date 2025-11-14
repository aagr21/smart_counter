import 'package:smart_counter/domain/entities/add_history.dart';

abstract class AddHistoriesRepository {
  List<AddHistory> getAll();
  AddHistory? getById(int id);
  AddHistory add(AddHistory addHistory);
  bool delete(AddHistory addHistory);
  AddHistory update(AddHistory addHistory);
}
