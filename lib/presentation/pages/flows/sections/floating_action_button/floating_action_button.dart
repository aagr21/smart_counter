import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/flows_controller.dart';

class FlowsFloatingActionButton extends GetView<FlowsController> {
  const FlowsFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () async {
        var result = await controller.launchAddFlowDialog();
        controller.resetFieldsFlowToAdd();
        if (result == null) return;
        final flow = controller.createFlow(result);
        controller.updateGroup(flow);
        controller.loadGroups();
        controller.loadFlows();
        controller.loadGroupOfCounters();
      },
    );
  }
}
