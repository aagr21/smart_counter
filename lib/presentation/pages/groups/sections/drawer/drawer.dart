import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/core/routes/app_routes.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class GruopsDrawer extends GetView<GroupsController> {
  const GruopsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Color(0xFF303030),
      child: Column(
        children: [
          const SizedBox(height: 45),
          ListTile(
            title: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: const Row(
                children: [
                  Icon(Icons.list),
                  SizedBox(width: 15),
                  Text('Todos los grupos'),
                ],
              ),
            ),
            onTap: () {
              Get.toNamed(AppRoutes.groups);
            },
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(top: 0),
              separatorBuilder: (context, index) {
                return const Divider(thickness: 0.7, height: 0);
              },
              itemCount: controller.groups.length,
              itemBuilder: (context, index) {
                final group = controller.groups[index];
                return ListTile(
                  onTap: () {
                    controller.selectGroup(group);
                    Get.toNamed(AppRoutes.counters);
                  },
                  title: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Icon(Icons.group_work),
                        SizedBox(width: 15),
                        Text(group.name!),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
