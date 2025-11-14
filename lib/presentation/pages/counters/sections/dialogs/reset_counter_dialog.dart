import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class ResetCounterDialog extends GetView<CountersController> {
  const ResetCounterDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        height: 110,
        width: 80,
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(100)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "¿Seguro que desea reiniciar el contador?",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                  onPressed: () {
                    Get.back(result: false);
                  },
                  child: Text(
                    "No",
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
                SizedBox(width: 15),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 51, 150, 109),
                  ),
                  onPressed: () {
                    Get.back(result: true);
                  },
                  child: Text(
                    "Sí",
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
