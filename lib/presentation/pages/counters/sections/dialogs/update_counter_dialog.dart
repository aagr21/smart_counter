import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import 'package:smart_counter/core/utils/widgets/color_field.dart';
import 'package:smart_counter/core/utils/widgets/input_field.dart';
import 'package:smart_counter/domain/entities/flow.dart' as f;
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class UpdateCounterDialog extends GetView<CountersController> {
  const UpdateCounterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        backgroundColor: Color(
          int.parse("0x${controller.counterToUpdate.backgroundColor}"),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Actualizar ${controller.counterToUpdate.name!} ${controller.counterToUpdate.flow!.name}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(
                      int.parse("0x${controller.counterToUpdate.textColor}"),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InputField(
                  initialValue: controller.counterToUpdate.name,
                  onChanged: (value) {
                    controller.setNameToUpdate(value);
                  },
                  color: Color(
                    int.parse("0x${controller.counterToUpdate.textColor}"),
                  ),
                  label: "Nombre del Contador",
                ),
                SizedBox(height: 20),
                DropdownMenu<f.Flow>(
                  initialSelection: controller.flows.firstWhere(
                    (flow) => flow.id! == controller.counterToUpdate.flow!.id!,
                  ),
                  textStyle: TextStyle(fontSize: 14),
                  onSelected: (value) {
                    controller.setFlowToUpdate(value!);
                  },
                  inputDecorationTheme: InputDecorationTheme(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 25,
                    ),
                    filled: true,
                    fillColor: Color.fromARGB(18, 239, 236, 236),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(
                        color: Color(
                          int.parse(
                            "0x${controller.counterToUpdate.textColor}",
                          ),
                        ),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                  width: double.infinity,
                  label: Text(
                    "Flujo",
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.counterToUpdate.textColor}"),
                      ),
                    ),
                  ),
                  dropdownMenuEntries: controller.flows
                      .map(
                        (e) =>
                            DropdownMenuEntry<f.Flow>(value: e, label: e.name!),
                      )
                      .toList(),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    'Color del fondo',
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.counterToUpdate.textColor}"),
                      ),
                      fontSize: 13,
                    ),
                  ),
                ),
                ColorField(
                  onColorChanged: (value) {
                    controller.setBackgroundColorToUpdate(
                      value
                          .toARGB32()
                          .toRadixString(16)
                          .padLeft(8, '0')
                          .toUpperCase(),
                    );
                  },
                  color: Color(
                    int.parse(
                      "0x${controller.counterToUpdate.backgroundColor}",
                    ),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.counterToUpdate.textColor}"),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    'Color del texto',
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.counterToUpdate.textColor}"),
                      ),
                      fontSize: 13,
                    ),
                  ),
                ),
                ColorField(
                  onColorChanged: (value) {
                    controller.setTextColorToUpdate(
                      value
                          .toARGB32()
                          .toRadixString(16)
                          .padLeft(8, '0')
                          .toUpperCase(),
                    );
                  },
                  color: Color(
                    int.parse("0x${controller.counterToUpdate.textColor}"),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.counterToUpdate.textColor}"),
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 55, 124, 189),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    controller.setShowMoreToUpdate(
                      !controller.showMoreToUpdate,
                    );
                  },
                  child: Text(
                    "Ver ${!controller.showMoreToUpdate ? "más" : "menos"}",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                if (controller.showMoreToUpdate)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue:
                                  "${controller.counterToUpdate.value}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToUpdate.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setValueToUpdate(null);
                                  return;
                                }
                                controller.setValueToUpdate(int.parse(value));
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToUpdate.textColor}",
                                  ),
                                ),
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color.fromARGB(
                                  18,
                                  239,
                                  236,
                                  236,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 18,
                                ),
                                label: Text(
                                  "Valor",
                                  style: TextStyle(fontSize: 12),
                                ),
                                labelStyle: TextStyle(
                                  color: Color(
                                    int.parse(
                                      "0x${controller.counterToUpdate.textColor}",
                                    ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              initialValue:
                                  "${controller.counterToUpdate.reset}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToUpdate.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setResetToUpdate(null);
                                  return;
                                }
                                controller.setResetToUpdate(int.parse(value));
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToUpdate.textColor}",
                                  ),
                                ),
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color.fromARGB(
                                  18,
                                  239,
                                  236,
                                  236,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 18,
                                ),
                                label: Text(
                                  "Valor de reinicio",
                                  style: TextStyle(fontSize: 12),
                                ),
                                labelStyle: TextStyle(
                                  color: Color(
                                    int.parse(
                                      "0x${controller.counterToUpdate.textColor}",
                                    ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue:
                                  "${controller.counterToUpdate.incremental}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToUpdate.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setIncrementalToUpdate(null);
                                  return;
                                }
                                controller.setIncrementalToUpdate(
                                  int.parse(value),
                                );
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToUpdate.textColor}",
                                  ),
                                ),
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color.fromARGB(
                                  18,
                                  239,
                                  236,
                                  236,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 18,
                                ),
                                label: Text(
                                  "Incremental (+)",
                                  style: TextStyle(fontSize: 12),
                                ),
                                labelStyle: TextStyle(
                                  color: Color(
                                    int.parse(
                                      "0x${controller.counterToUpdate.textColor}",
                                    ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              initialValue:
                                  "${controller.counterToUpdate.decremental}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToUpdate.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setDecrementalToUpdate(null);
                                  return;
                                }
                                controller.setDecrementalToUpdate(
                                  int.parse(value),
                                );
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToUpdate.textColor}",
                                  ),
                                ),
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: const Color.fromARGB(
                                  18,
                                  239,
                                  236,
                                  236,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 18,
                                ),
                                label: Text(
                                  "Decremental (-)",
                                  style: TextStyle(fontSize: 12),
                                ),
                                labelStyle: TextStyle(
                                  color: Color(
                                    int.parse(
                                      "0x${controller.counterToUpdate.textColor}",
                                    ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(
                                      int.parse(
                                        "0x${controller.counterToUpdate.textColor}",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                SizedBox(height: 8),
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
                    Obx(
                      () => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            66,
                            118,
                            97,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: controller.isCounterToUpdateValid
                            ? () {
                                Get.back(result: controller.counterToUpdate);
                              }
                            : null,
                        child: Text(
                          "Aceptar",
                          style: controller.isCounterToUpdateValid
                              ? const TextStyle(color: Colors.white)
                              : null,
                        ),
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
