import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class UpdateGridCountGroupDialog extends GetView<GroupsController> {
  const UpdateGridCountGroupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        height: 140,
        width: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(100)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Seleccione el número de columnas"),
            const SizedBox(height: 10),
            Container(
              height: 70,
              margin: const EdgeInsets.symmetric(horizontal: 15),
              child: ListView.separated(
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: 50,
                    width: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        backgroundColor: Colors.pink,
                      ),
                      onPressed: () {
                        Get.back(result: index + 1);
                      },
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
