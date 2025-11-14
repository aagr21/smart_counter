import 'package:flutter/material.dart';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';
import 'package:smart_counter/core/routes/app_routes.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class GroupsBody extends GetView<GroupsController> {
  const GroupsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF303030),
      margin: EdgeInsets.only(top: 10),
      child: Obx(
        () => controller.groups.isEmpty
            ? Center(child: Text("No hay grupos"))
            : ReorderableListView.builder(
                onReorder: (oldIndex, newIndex) async {
                  if (oldIndex < newIndex) {
                    newIndex -= 1;
                  }
                  controller.updateSortOrder(oldIndex, newIndex);
                },
                itemCount: controller.groups.length,
                itemBuilder: (context, index) {
                  final group = controller.groups[index];
                  return Dismissible(
                    key: Key(group.id!.toString()),
                    child: Container(
                      height: 95,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Color(int.parse("0x${group.backgroundColor}")),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        border: BoxBorder.all(
                          color: Color(int.parse("0x${group.textColor}")),
                          width: 0.5,
                        ),
                      ),
                      child: Material(
                        elevation: 15,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: Color(int.parse("0x${group.backgroundColor}")),
                        child: InkWell(
                          onTap: () {
                            controller.selectGroup(group);
                            Get.toNamed(AppRoutes.counters);
                          },
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 25,
                                child: Row(
                                  children: [
                                    const SizedBox(height: 0, width: 30),
                                    SizedBox(
                                      width: 215,
                                      child: AutoSizeText(
                                        group.name!,
                                        minFontSize: 10,
                                        maxFontSize: 14,
                                        wrapWords: true,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(
                                            int.parse("0x${group.textColor!}"),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    PopupMenuButton<PopupMenuOption>(
                                      position: PopupMenuPosition.over,
                                      child: Icon(
                                        Icons.more_vert,
                                        size: 20,
                                        color: Color(
                                          int.parse("0x${group.textColor}"),
                                        ),
                                      ),
                                      itemBuilder: (context) =>
                                          [
                                                PopupMenuOption(
                                                  text: "Editar Grupo",
                                                  onTap: () async {
                                                    controller.setGroupToUpdate(
                                                      group,
                                                    );
                                                    final result = await controller
                                                        .launchUpdateGroupDialog();
                                                    if (result == null) {
                                                      return;
                                                    }
                                                    controller.updateGroup(
                                                      result,
                                                    );
                                                    controller.loadGroups();
                                                  },
                                                  icon: Icons.edit,
                                                ),
                                                PopupMenuOption(
                                                  text: "Duplicar",
                                                  onTap: () {},
                                                  icon: Icons.copy,
                                                ),
                                                PopupMenuOption(
                                                  text: "Compartir",
                                                  onTap: () async {
                                                    final result =
                                                        await controller
                                                            .launchExportDialog();
                                                    if (result == null) return;
                                                    await controller.shareGroup(
                                                      result,
                                                      group,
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
                                                (option) =>
                                                    PopupMenuItem<
                                                      PopupMenuOption
                                                    >(
                                                      value: option,
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Icon(
                                                            option.icon,
                                                            size: 20,
                                                          ),
                                                          SizedBox(width: 8),
                                                          Text(
                                                            option.text,
                                                            style: TextStyle(
                                                              fontSize: 14,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                              )
                                              .toList(),
                                      onSelected: (value) {
                                        value.onTap();
                                      },
                                    ),
                                    const SizedBox(height: 0, width: 15),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                                child: Row(
                                  children: [
                                    const SizedBox(height: 0, width: 30),
                                    AutoSizeText(
                                      'Flujos:',
                                      maxLines: 1,
                                      minFontSize: 10,
                                      maxFontSize: 14,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(
                                          int.parse("0x${group.textColor}"),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    AutoSizeText(
                                      "${group.flows!.length}",
                                      maxLines: 1,
                                      minFontSize: 10,
                                      maxFontSize: 14,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(
                                          int.parse("0x${group.textColor}"),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 0, width: 20),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                                child: Row(
                                  children: [
                                    const SizedBox(height: 0, width: 30),
                                    AutoSizeText(
                                      'Contadores:',
                                      maxLines: 1,
                                      minFontSize: 10,
                                      maxFontSize: 14,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(
                                          int.parse("0x${group.textColor}"),
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    AutoSizeText(
                                      "${group.countCounters}",
                                      maxLines: 1,
                                      minFontSize: 10,
                                      maxFontSize: 14,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(
                                          int.parse("0x${group.textColor}"),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 0, width: 20),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
