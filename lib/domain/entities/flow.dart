import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/entities/group.dart';

class Flow {
  final int? id;
  final String? name;
  final Group? group;
  final List<Counter>? counters;

  Flow({this.id, this.name, this.group, this.counters});

  Flow copyWith({
    int? id,
    String? name,
    Group? group,
    bool groupPassed = false,
    List<Counter>? counters,
  }) {
    return Flow(
      id: id ?? this.id,
      name: name ?? this.name,
      group: groupPassed ? group : (group ?? this.group),
      counters: counters ?? this.counters,
    );
  }

  @override
  String toString() {
    return "Flow(id: $id, name: $name, counters: $counters)";
  }
}
