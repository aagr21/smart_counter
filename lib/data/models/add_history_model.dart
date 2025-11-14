import 'package:objectbox/objectbox.dart';

import 'package:smart_counter/data/models/counter_model.dart';
import 'package:smart_counter/domain/entities/add_history.dart';

@Entity()
class AddHistoryModel {
  @Id()
  int? id;
  String action;
  @Property(type: PropertyType.dateNano)
  DateTime createdAt;

  final counter = ToOne<CounterModel>();

  AddHistoryModel({this.id, required this.action, required DateTime? createdAt})
    : createdAt = createdAt ?? DateTime.now();

  AddHistory toEntity({bool includeCounter = false}) {
    return AddHistory(
      id: id,
      action: action,
      createdAt: createdAt,
      counter: includeCounter
          ? counter.target!.toEntity(includeFlow: true)
          : null,
    );
  }

  factory AddHistoryModel.fromEntity(AddHistory addHistory) {
    return AddHistoryModel(
      id: addHistory.id,
      action: addHistory.action!,
      createdAt: addHistory.createdAt,
    );
  }
}
