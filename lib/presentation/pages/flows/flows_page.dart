import 'package:flutter/material.dart';

import 'package:smart_counter/presentation/pages/flows/sections/app_bar/app_bar.dart';
import 'package:smart_counter/presentation/pages/flows/sections/body/body.dart';
import 'package:smart_counter/presentation/pages/flows/sections/floating_action_button/floating_action_button.dart';

class FlowsPage extends StatelessWidget {
  const FlowsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FlowsAppBar(),
      floatingActionButton: FlowsFloatingActionButton(),
      body: FlowsBody(),
    );
  }
}
