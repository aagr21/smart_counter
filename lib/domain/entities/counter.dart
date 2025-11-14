import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/entities/flow.dart';

class Counter {
  final int? id;
  final String? name;
  final String? backgroundColor;
  final String? textColor;
  final int? value;
  final int? incremental;
  final int? decremental;
  final int? reset;
  final int? sortOrder;
  final Flow? flow;
  final List<AddHistory>? addHistories;

  Counter({
    this.id,
    this.name,
    this.backgroundColor,
    this.textColor,
    this.value,
    this.incremental,
    this.decremental,
    this.reset,
    this.sortOrder,
    this.flow,
    this.addHistories,
  });

  Counter copyWith({
    int? id,
    String? name,
    String? backgroundColor,
    String? textColor,
    int? value,
    int? incremental,
    int? decremental,
    int? reset,
    int? sortOrder,
    Flow? flow,
    List<AddHistory>? addHistories,
  }) {
    return Counter(
      id: id ?? this.id,
      name: name ?? this.name,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      value: value ?? this.value,
      incremental: incremental ?? this.incremental,
      decremental: decremental ?? this.decremental,
      reset: reset ?? this.reset,
      sortOrder: sortOrder ?? this.sortOrder,
      flow: flow ?? this.flow,
      addHistories: addHistories ?? this.addHistories,
    );
  }

  /// Crea una copia del contador con ID explícitamente nulo
  Counter copyWithoutId() {
    return Counter(
      id: null,
      name: name,
      backgroundColor: backgroundColor,
      textColor: textColor,
      value: value,
      incremental: incremental,
      decremental: decremental,
      reset: reset,
      sortOrder: sortOrder,
      flow: flow,
      addHistories: addHistories,
    );
  }

  /// Crea una copia del contador con flow explícitamente nulo
  Counter copyWithoutFlow() {
    return Counter(
      id: id,
      name: name,
      backgroundColor: backgroundColor,
      textColor: textColor,
      value: value,
      incremental: incremental,
      decremental: decremental,
      reset: reset,
      sortOrder: sortOrder,
      flow: null,
      addHistories: addHistories,
    );
  }

  @override
  String toString() {
    return "Counter(id: $id, name: $name, backgroundColor: $backgroundColor, textColor: $textColor, value: $value, incremental: $incremental, decremental: $decremental, sortOrder: $sortOrder, addHistories: $addHistories)";
  }
}
