import 'package:objectbox/objectbox.dart';

import 'package:smart_counter/data/models/add_history_model.dart';
import 'package:smart_counter/data/models/flow_model.dart';
import 'package:smart_counter/domain/entities/counter.dart';

@Entity()
class CounterModel {
  @Id()
  int? id;
  String name;
  String backgroundColor;
  String textColor;
  int value;
  int incremental;
  int decremental;
  int reset;
  int sortOrder;

  final flow = ToOne<FlowModel>();
  @Backlink()
  final addHistories = ToMany<AddHistoryModel>();

  CounterModel({
    this.id,
    required this.name,
    required this.backgroundColor,
    required this.textColor,
    required this.value,
    required this.incremental,
    required this.decremental,
    required this.reset,
    required this.sortOrder,
  });

  Counter toEntity({
    bool includeFlow = false,
    bool includeAddHistories = false,
  }) => Counter(
    id: id,
    name: name,
    backgroundColor: backgroundColor,
    textColor: textColor,
    value: value,
    incremental: incremental,
    decremental: decremental,
    sortOrder: sortOrder,
    reset: reset,
    flow: includeFlow ? flow.target!.toEntity() : null,
    addHistories: includeAddHistories
        ? addHistories
              .map((element) => element.toEntity(includeCounter: true))
              .toList()
        : [],
  );

  factory CounterModel.fromEntity(Counter counter) {
    return CounterModel(
      id: counter.id,
      name: counter.name!,
      backgroundColor: counter.backgroundColor!,
      textColor: counter.textColor!,
      value: counter.value!,
      incremental: counter.incremental!,
      decremental: counter.decremental!,
      reset: counter.reset!,
      sortOrder: counter.sortOrder!,
    );
  }
}
