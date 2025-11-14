import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class GroupsFloatingActionButton extends GetView<GroupsController> {
  const GroupsFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      child: Icon(Icons.add),
      onPressed: () async {
        final result = await controller.launchAddGroupDialog();
        controller.resetFieldsGroupToAdd();
        if (result == null) return;
        controller.addGroup(result);
        controller.loadGroups();
      },
    );
  }
}
