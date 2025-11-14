import 'package:flutter/material.dart';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';
import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class TwoColumnsCard extends GetView<CountersController> {
  const TwoColumnsCard({super.key, required this.counter});

  final Counter counter;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        border: Border.all(color: Colors.white, width: 0.15),
        color: Color(int.parse("0x${counter.backgroundColor!}")),
      ),
      child: Material(
        color: Color(int.parse("0x${counter.backgroundColor!}")),
        elevation: 15,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        child: Stack(
          children: [
            Positioned(
              top: 7,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 0,
                ),
                margin: EdgeInsets.zero,
                height: 30,
                alignment: Alignment.center,
                child: AutoSizeText(
                  "${counter.name!} ${counter.flow!.name!}",
                  minFontSize: 12,
                  maxFontSize: 18,
                  textAlign: TextAlign.center,
                  wrapWords: true,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            Positioned(
              top: 20,
              left: 10,
              child: IconButton(
                iconSize: 20,
                onPressed: () async {
                  final result = await controller.launchResetCounterDialog();
                  if (result == true) {
                    controller.resetCounter(counter);
                    controller.loadGroups();
                    await controller.playSound();
                  }
                },
                icon: Icon(Icons.refresh),
                splashRadius: 17,
              ),
            ),
            Center(
              child: Text("${counter.value!}", style: TextStyle(fontSize: 27)),
            ),
            Positioned(
              top: 20,
              right: 10,
              child: PopupMenuButton<PopupMenuOption>(
                splashRadius: 20,
                position: PopupMenuPosition.over,
                onSelected: (value) {
                  value.onTap();
                },
                itemBuilder: (context) =>
                    [
                          PopupMenuOption(
                            text: "Editar Contador",
                            onTap: () async {
                              controller.setCounterToUpdate(counter);
                              final result = await controller
                                  .launchUpdateCounterDialog();
                              if (result == null) return;
                              controller.updateCounter(result);
                              controller.loadGroups();
                              await controller.playSound();
                            },
                            icon: Icons.edit,
                          ),
                          PopupMenuOption(
                            text: "Duplicar Contador",
                            onTap: () async {
                              final newCounter = controller.duplicateCounter(
                                counter,
                              );
                              controller.shiftFollowingCounters(newCounter);
                              controller.loadGroups();
                              await controller.playSound();
                            },
                            icon: Icons.copy,
                          ),
                        ]
                        .map(
                          (option) => PopupMenuItem<PopupMenuOption>(
                            value: option,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(width: 8),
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
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    iconSize: 35,
                    onPressed: () async {
                      if (counter.value! != 0) {
                        controller.decrementCounter(counter);
                        controller.deleteAddHistory(counter.addHistories!.last);
                        controller.loadGroups();
                      }
                      await controller.playSound();
                    },
                    icon: Icon(Icons.remove),
                    splashRadius: 25,
                  ),
                  SizedBox(width: 12),
                  Container(height: 20, width: 2, color: Colors.white),
                  SizedBox(width: 12),
                  IconButton(
                    iconSize: 35,
                    onPressed: () async {
                      controller.incrementCounter(counter);
                      controller.createAddHistory(
                        AddHistory(action: "+", counter: counter),
                      );
                      controller.loadGroups();
                      await controller.playSound();
                    },
                    icon: Icon(Icons.add),
                    splashRadius: 25,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
