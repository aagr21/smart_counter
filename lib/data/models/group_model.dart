import 'package:objectbox/objectbox.dart';

import 'package:smart_counter/data/models/flow_model.dart';
import 'package:smart_counter/domain/entities/group.dart';

@Entity()
class GroupModel {
  @Id()
  int? id;
  String name;
  String backgroundColor;
  String textColor;
  int sortOrder;
  int gridCount;

  @Backlink()
  final flows = ToMany<FlowModel>();

  GroupModel({
    this.id,
    required this.name,
    required this.backgroundColor,
    required this.textColor,
    required this.sortOrder,
    required this.gridCount,
  });

  Group toEntity({bool includeFlows = false}) => Group(
    id: id,
    name: name,
    backgroundColor: backgroundColor,
    textColor: textColor,
    sortOrder: sortOrder,
    gridCount: gridCount,
    flows: includeFlows
        ? flows
              .map((element) => element.toEntity(includeCounters: includeFlows))
              .toList()
        : [],
  );

  factory GroupModel.fromEntity(Group group) {
    return GroupModel(
      id: group.id,
      name: group.name!,
      backgroundColor: group.backgroundColor!,
      textColor: group.textColor!,
      gridCount: group.gridCount!,
      sortOrder: group.sortOrder!,
    );
  }
}
