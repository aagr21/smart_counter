import 'package:objectbox/objectbox.dart';

import 'package:smart_counter/data/models/counter_model.dart';
import 'package:smart_counter/data/models/group_model.dart';
import 'package:smart_counter/domain/entities/flow.dart';

@Entity()
class FlowModel {
  @Id()
  int? id;
  String name;
  final group = ToOne<GroupModel>();
  @Backlink()
  final counters = ToMany<CounterModel>();

  FlowModel({this.id, required this.name});

  Flow toEntity({bool includeCounters = false}) {
    return Flow(
      id: id,
      name: name,
      group: group.target?.toEntity(),
      counters: includeCounters
          ? counters
                .map(
                  (e) =>
                      e.toEntity(includeFlow: true, includeAddHistories: true),
                )
                .toList()
          : [],
    );
  }

  factory FlowModel.fromEntity(Flow flow) {
    return FlowModel(id: flow.id, name: flow.name!);
  }
}
