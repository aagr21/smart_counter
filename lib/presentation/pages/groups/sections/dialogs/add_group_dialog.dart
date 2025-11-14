import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/core/utils/widgets/color_field.dart';
import 'package:smart_counter/core/utils/widgets/input_field.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class AddGroupDialog extends GetView<GroupsController> {
  const AddGroupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        backgroundColor: Color(
          int.parse("0x${controller.groupToAdd.backgroundColor}"),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  'Nuevo Grupo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(
                      int.parse("0x${controller.groupToAdd.textColor}"),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InputField(
                  onChanged: (value) {
                    controller.setNameToAdd(value);
                  },
                  color: Color(
                    int.parse("0x${controller.groupToAdd.textColor}"),
                  ),
                  label: "Nombre del Grupo",
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    'Color del fondo',
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.groupToAdd.textColor}"),
                      ),
                      fontSize: 13,
                    ),
                  ),
                ),
                ColorField(
                  onColorChanged: (value) {
                    controller.setBackgroundColorToAdd(
                      value
                          .toARGB32()
                          .toRadixString(16)
                          .padLeft(8, '0')
                          .toUpperCase(),
                    );
                  },
                  color: Color(
                    int.parse("0x${controller.groupToAdd.backgroundColor}"),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.groupToAdd.textColor}"),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    'Color del texto',
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.groupToAdd.textColor}"),
                      ),
                      fontSize: 13,
                    ),
                  ),
                ),
                ColorField(
                  onColorChanged: (value) {
                    controller.setTextColorToAdd(
                      value
                          .toARGB32()
                          .toRadixString(16)
                          .padLeft(8, '0')
                          .toUpperCase(),
                    );
                  },
                  color: Color(
                    int.parse("0x${controller.groupToAdd.textColor}"),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.groupToAdd.textColor}"),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Get.back(result: null);
                      },
                      child: Text(
                        "Cancelar",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 14),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 66, 118, 97),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: controller.isGroupToAddValid
                          ? () {
                              Get.back(
                                result: controller.groupToAdd.copyWith(
                                  sortOrder: controller.groups.length + 1,
                                ),
                              );
                            }
                          : null,
                      child: Text(
                        "Aceptar",
                        style: controller.isGroupToAddValid
                            ? const TextStyle(color: Colors.white)
                            : null,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
