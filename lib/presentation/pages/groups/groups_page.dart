import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/groups_controller.dart';
import 'package:smart_counter/presentation/pages/groups/sections/app_bar/app_bar.dart';
import 'package:smart_counter/presentation/pages/groups/sections/body/body.dart';
import 'package:smart_counter/presentation/pages/groups/sections/drawer/drawer.dart';
import 'package:smart_counter/presentation/pages/groups/sections/floating_action_button/floating_action_button.dart';

class GroupsPage extends GetView<GroupsController> {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GroupsAppBar(),
      drawer: GruopsDrawer(),
      body: GroupsBody(),
      floatingActionButton: GroupsFloatingActionButton(),
    );
  }
}
