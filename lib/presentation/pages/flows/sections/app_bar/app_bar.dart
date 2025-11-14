import 'package:flutter/material.dart';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/flows_controller.dart';

class FlowsAppBar extends GetView<FlowsController>
    implements PreferredSizeWidget {
  const FlowsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: Color(
        int.parse("0x${controller.group.backgroundColor}"),
      ),
      title: AutoSizeText(
        "Flujos de: ${controller.group.name}",
        minFontSize: 8,
        maxFontSize: 14,
        wrapWords: true,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
