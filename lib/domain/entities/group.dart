import 'package:smart_counter/domain/entities/flow.dart';

class Group {
  final int? id;
  final String? name;
  final String? backgroundColor;
  final String? textColor;
  final int? sortOrder;
  final int? gridCount;
  final List<Flow>? flows;

  Group({
    this.id,
    this.name,
    this.backgroundColor,
    this.textColor,
    this.sortOrder,
    this.gridCount,
    this.flows,
  });

  int get countCounters {
    int count = 0;
    for (final flow in flows!) {
      count = count + flow.counters!.length;
    }
    return count;
  }

  Group copyWith({
    int? id,
    String? name,
    String? backgroundColor,
    String? textColor,
    int? sortOrder,
    int? gridCount,
    List<Flow>? flows,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
      sortOrder: sortOrder ?? this.sortOrder,
      gridCount: gridCount ?? this.gridCount,
      flows: flows ?? this.flows,
    );
  }

  @override
  String toString() {
    return "Group(id: $id, name: $name, backgroundColor: $backgroundColor, textColor: $textColor, sortOrder: $sortOrder, gridCount: $gridCount, flows: $flows)";
  }
}
