import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_counter/presentation/controllers/flows_controller.dart';

class UpdateFlowDialog extends GetView<FlowsController> {
  const UpdateFlowDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text("Editar Flujo: ${controller.flowToUpdate.name}"),
                SizedBox(height: 25),
                TextFormField(
                  initialValue: controller.flowToUpdate.name,
                  onChanged: (value) {
                    controller.setNameToUpdate(value);
                  },
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    label: Text(
                      "Nombre del flujo",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(height: 15),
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
                      onPressed: controller.flowToUpdate.name!.isNotEmpty
                          ? () {
                              Get.back(result: controller.flowToUpdate);
                            }
                          : null,
                      child: Text(
                        "Actualizar",
                        style: controller.flowToUpdate.name!.isNotEmpty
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
