import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';
import 'package:smart_counter/core/routes/app_routes.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class CountersFloatingActionButton extends GetView<CountersController> {
  const CountersFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () async {
        final RenderBox button = context.findRenderObject() as RenderBox;
        final RenderBox overlay =
            Overlay.of(context).context.findRenderObject() as RenderBox;
        final Offset position = button.localToGlobal(
          Offset.zero,
          ancestor: overlay,
        );

        final result = await showMenu<PopupMenuOption>(
          context: context,
          position: RelativeRect.fromLTRB(
            position.dx,
            position.dy,
            overlay.size.width - position.dx,
            overlay.size.height - position.dy,
          ),
          items:
              [
                    if (controller.flows.isNotEmpty)
                      PopupMenuOption(
                        text: "Agregar Contador",
                        onTap: () async {
                          final result = await controller
                              .launchAddCounterDialog();
                          controller.resetFieldsCounterToAdd();
                          if (result == null) return;
                          final counter = controller.createCounter(
                            result.copyWith(
                              flow: result.flow!.copyWith(
                                group: controller.group,
                              ),
                            ),
                          );
                          controller.updateFlow(counter);
                          controller.loadGroups();
                        },
                        icon: Icons.add_circle_outline,
                      ),
                    PopupMenuOption(
                      text: "Agregar Flujo",
                      onTap: () {
                        Get.toNamed(AppRoutes.flows);
                      },
                      icon: Icons.add_circle_outline,
                    ),
                  ]
                  .map(
                    (option) => PopupMenuItem<PopupMenuOption>(
                      value: option,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (controller.flows.isNotEmpty) SizedBox(width: 10),
                          Icon(option.icon, size: 20),
                          SizedBox(width: 8),
                          Text(option.text, style: TextStyle(fontSize: 13.75)),
                        ],
                      ),
                    ),
                  )
                  .toList(),
        );
        if (result == null) return;
        result.onTap();
      },
    );
  }
}
