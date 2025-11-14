import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/counters_controller.dart';
import 'package:smart_counter/presentation/pages/counters/body/body.dart';
import 'package:smart_counter/presentation/pages/counters/sections/app_bar/app_bar.dart';
import 'package:smart_counter/presentation/pages/counters/sections/floating_action_button/floating_action_button.dart';
import 'package:smart_counter/presentation/pages/groups/sections/drawer/drawer.dart';

class CountersPage extends GetView<CountersController> {
  const CountersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: GruopsDrawer(),
      appBar: CountersAppBar(),
      floatingActionButton: CountersFloatingActionButton(),
      body: CountersBody(),
    );
  }
}
