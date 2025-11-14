import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';

import 'package:smart_counter/presentation/controllers/flows_controller.dart';

class FlowsBody extends GetView<FlowsController> {
  const FlowsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        margin: EdgeInsets.only(top: 10, left: 10, right: 10),
        child: GridView.builder(
          itemCount: controller.flows.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            childAspectRatio: 1.7,
          ),
          itemBuilder: (context, index) {
            final flow = controller.flows[index];
            return Material(
              elevation: 10,
              borderRadius: BorderRadius.all(Radius.circular(20)),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 0.5),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  color: const Color.fromARGB(255, 45, 45, 45),
                ),
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [Text(flow.name!)],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: PopupMenuButton<PopupMenuOption>(
                        splashRadius: 20,
                        position: PopupMenuPosition.over,
                        onSelected: (value) {
                          value.onTap();
                        },
                        itemBuilder: (context) =>
                            [
                                  PopupMenuOption(
                                    text: "Ajustes de Flujo",
                                    onTap: () async {
                                      controller.setFlowToUpdate(flow);
                                      final result = await controller
                                          .launchUpdateFlowDialog();
                                      if (result == null) return;

                                      controller.updateFlow(
                                        result.copyWith(
                                          group: controller.group.copyWith(
                                            flows: [],
                                          ),
                                        ),
                                      );
                                      controller.loadGroups();
                                      controller.loadGroupOfCounters();
                                      controller.loadFlows();
                                    },
                                    icon: Icons.settings,
                                  ),
                                  PopupMenuOption(
                                    text: "Eliminar Flujo",
                                    onTap: () {},
                                    icon: Icons.delete,
                                  ),
                                ]
                                .map(
                                  (option) => PopupMenuItem<PopupMenuOption>(
                                    value: option,
                                    child: Text(
                                      option.text,
                                      style: TextStyle(fontSize: 14),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
