import 'package:flutter/widgets.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/counters_controller.dart';
import 'package:smart_counter/presentation/pages/counters/body/cards/one_column_card.dart';
import 'package:smart_counter/presentation/pages/counters/body/cards/three_columns_card.dart';
import 'package:smart_counter/presentation/pages/counters/body/cards/two_columns_card.dart';

class CountersBody extends GetView<CountersController> {
  const CountersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(7),
      child: Obx(() {
        final group = controller.group!;
        return ListView(
          children: [
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: controller.counters.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
                childAspectRatio: group.gridCount == 1
                    ? 3.5
                    : group.gridCount == 2
                    ? 1.4
                    : 1,
                crossAxisCount: group.gridCount!,
              ),
              itemBuilder: (context, index) {
                final counter = controller.counters[index];
                final gridCount = group.gridCount!;
                if (gridCount == 1) {
                  return OneColumnCard(counter: counter);
                } else if (gridCount == 2) {
                  return TwoColumnsCard(counter: counter);
                } else {
                  return ThreeColumnsCard(counter: counter);
                }
              },
            ),
            SizedBox(height: 70),
          ],
        );
      }),
    );
  }
}
