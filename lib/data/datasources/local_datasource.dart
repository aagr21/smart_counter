import 'package:objectbox/objectbox.dart';

class LocalDatasource<T> {
  late final Box<T> _box;
  final Store store;

  Box<T> get box => _box;

  LocalDatasource({required this.store}) {
    _box = store.box<T>();
  }

  List<T> getAll() {
    return _box.getAll();
  }

  T? getById(int id) {
    return _box.get(id);
  }

  T add(T t) {
    final id = _box.put(t);
    return getById(id)!;
  }

  bool remove(int id) => _box.remove(id);

  T update(T t) {
    int id = _box.put(t, mode: PutMode.update);
    return _box.get(id) ?? t;
  }
}
