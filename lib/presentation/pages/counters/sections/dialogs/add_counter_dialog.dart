import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import 'package:smart_counter/core/utils/widgets/color_field.dart';
import 'package:smart_counter/core/utils/widgets/input_field.dart';
import 'package:smart_counter/domain/entities/flow.dart' as f;
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class AddCounterDialog extends GetView<CountersController> {
  const AddCounterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        backgroundColor: Color(
          int.parse("0x${controller.counterToAdd.backgroundColor}"),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  'Nuevo Contador',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(
                      int.parse("0x${controller.counterToAdd.textColor}"),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                InputField(
                  onChanged: (value) {
                    controller.setNameToAdd(value);
                  },
                  color: Color(
                    int.parse("0x${controller.counterToAdd.textColor}"),
                  ),
                  label: "Nombre del Contador",
                ),
                SizedBox(height: 20),
                DropdownMenu<f.Flow>(
                  textStyle: TextStyle(fontSize: 14),
                  onSelected: (value) {
                    controller.setFlowToAdd(value!);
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
                          int.parse("0x${controller.counterToAdd.textColor}"),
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
                        int.parse("0x${controller.counterToAdd.textColor}"),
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
                        int.parse("0x${controller.counterToAdd.textColor}"),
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
                    int.parse("0x${controller.counterToAdd.backgroundColor}"),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.counterToAdd.textColor}"),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  child: Text(
                    'Color del texto',
                    style: TextStyle(
                      color: Color(
                        int.parse("0x${controller.counterToAdd.textColor}"),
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
                    int.parse("0x${controller.counterToAdd.textColor}"),
                  ),
                  borderColor: Color(
                    int.parse("0x${controller.counterToAdd.textColor}"),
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
                    controller.setShowMoreToAdd(!controller.showMoreToAdd);
                  },
                  child: Text(
                    "Ver ${!controller.showMoreToAdd ? "más" : "menos"}",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                if (controller.showMoreToAdd)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              initialValue: "${controller.counterToAdd.value}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: false,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToAdd.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setValueToAdd(null);
                                  return;
                                }
                                controller.setValueToAdd(int.parse(value));
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToAdd.textColor}",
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
                                      "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                              initialValue: "${controller.counterToAdd.reset}",
                              textCapitalization: TextCapitalization.sentences,
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: false,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'^(0|[1-9][0-9]*)$'),
                                ),
                              ],
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToAdd.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setResetToAdd(null);
                                  return;
                                }
                                controller.setResetToAdd(int.parse(value));
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToAdd.textColor}",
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
                                      "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                  "${controller.counterToAdd.incremental!}",
                              textCapitalization: TextCapitalization.sentences,
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToAdd.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setIncrementalToAdd(1);
                                  return;
                                }
                                controller.setIncrementalToAdd(
                                  int.parse(value),
                                );
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToAdd.textColor}",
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
                                      "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                  "${controller.counterToAdd.decremental!}",
                              textCapitalization: TextCapitalization.sentences,
                              cursorColor: Color(
                                int.parse(
                                  "0x${controller.counterToAdd.textColor}",
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isEmpty) {
                                  controller.setDecrementalToAdd(1);
                                  return;
                                }
                                controller.setDecrementalToAdd(
                                  int.parse(value),
                                );
                              },
                              style: TextStyle(
                                color: Color(
                                  int.parse(
                                    "0x${controller.counterToAdd.textColor}",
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
                                      "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                                        "0x${controller.counterToAdd.textColor}",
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
                        onPressed: controller.isCounterToAddValid
                            ? () {
                                Get.back(
                                  result: controller.counterToAdd.copyWith(
                                    sortOrder: controller.counters.length + 1,
                                  ),
                                );
                              }
                            : null,
                        child: Text(
                          "Aceptar",
                          style: controller.isCounterToAddValid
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
