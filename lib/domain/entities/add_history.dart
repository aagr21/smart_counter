import 'package:smart_counter/domain/entities/counter.dart';

class AddHistory {
  final int? id;
  final String? action;
  final DateTime? createdAt;
  final Counter? counter;

  AddHistory({this.id, this.action, this.createdAt, this.counter});

  AddHistory copyWith({
    int? id,
    String? action,
    DateTime? createdAt,
    Counter? counter,
  }) {
    return AddHistory(
      id: id ?? this.id,
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
      counter: counter ?? this.counter,
    );
  }

  @override
  String toString() {
    return "AddHistory(id: $id, action: $action, createdAt: $createdAt, counter: $counter)";
  }
}
