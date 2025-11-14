import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';

import 'package:smart_counter/presentation/controllers/counters_controller.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class CountersAppBar extends GetView<CountersController>
    implements PreferredSizeWidget {
  const CountersAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AppBar(
        backgroundColor: Color(
          int.parse("0x${controller.group!.backgroundColor!}"),
        ),
        foregroundColor: Color(int.parse("0x${controller.group!.textColor!}")),
        leadingWidth: 100,
        actions: [
          IconButton(
            onPressed: () async {
              final groupsController = GroupsController.to;
              final result = await groupsController
                  .launchUpdateGridCountGroupDialog();
              if (result == null) return;
              groupsController.updateGroup(
                controller.group!.copyWith(gridCount: result),
              );
              groupsController.loadGroups();
              controller.group = groupsController.groups.firstWhere(
                (group) => group.id! == controller.group!.id!,
              );
            },
            icon: Icon(Icons.grid_view_rounded),
          ),
          PopupMenuButton<PopupMenuOption>(
            icon: Icon(
              Icons.more_vert,
              color: Color(int.parse("0x${controller.group!.textColor!}")),
            ),
            onSelected: (value) {
              value.onTap();
            },
            itemBuilder: (context) =>
                [
                      PopupMenuOption(
                        text: "Editar Grupo",
                        onTap: () async {
                          final groupsController = GroupsController.to;
                          groupsController.setGroupToUpdate(controller.group!);
                          final result = await groupsController
                              .launchUpdateGroupDialog();
                          if (result == null) return;
                          groupsController.updateGroup(result);
                          groupsController.loadGroups();
                          controller.group = groupsController.groups.firstWhere(
                            (group) => group.id! == controller.group!.id!,
                          );
                        },
                        icon: Icons.edit,
                      ),
                      PopupMenuOption(
                        text: "Compartir",
                        onTap: () async {
                          final result = await controller.launchExportDialog();
                          if (result == null) return;
                          await controller.shareGroup(
                            result,
                            controller.group!,
                          );
                        },
                        icon: Icons.share,
                      ),
                      PopupMenuOption(
                        text: "Ver historial",
                        onTap: () {},
                        icon: Icons.history,
                      ),
                    ]
                    .map(
                      (PopupMenuOption option) =>
                          PopupMenuItem<PopupMenuOption>(
                            value: option,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(option.icon, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  option.text,
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                    )
                    .toList(),
          ),
        ],
        leading: Row(
          children: [
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: Color(
                      int.parse("0x${controller.group!.textColor!}"),
                    ),
                  ),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                );
              },
            ),
            IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
              color: Color(int.parse("0x${controller.group!.textColor!}")),
            ),
          ],
        ),
        title: AutoSizeText(
          controller.group!.name!,
          minFontSize: 8,
          wrapWords: true,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
    );
  }
}
