import 'package:flutter/material.dart';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/popup_menu_option.dart';
import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class OneColumnCard extends GetView<CountersController> {
  const OneColumnCard({super.key, required this.counter});

  final Counter counter;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        border: Border.all(color: Colors.white, width: 0.15),
      ),
      child: Material(
        color: Color(int.parse("0x${counter.backgroundColor!}")),
        elevation: 15,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        child: Stack(
          children: [
            Positioned(
              left: 20,
              top: 0,
              bottom: 0,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () async {
                      if (counter.value! != 0) {
                        controller.decrementCounter(counter);
                        controller.deleteAddHistory(counter.addHistories!.last);
                        controller.loadGroups();
                      }
                      await controller.playSound();
                    },
                    icon: Icon(Icons.remove),
                    color: Color(int.parse("0x${counter.textColor!}")),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 50,
                    width: 2,
                    color: Color(int.parse("0x${counter.textColor!}")),
                  ),
                ],
              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 27,
                    width: 180,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 0,
                    ),
                    child: AutoSizeText(
                      minFontSize: 10,
                      maxFontSize: 16,
                      textAlign: TextAlign.center,
                      wrapWords: true,
                      "${counter.name!} ${counter.flow!.name!}",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(int.parse("0x${counter.textColor!}")),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "${counter.value!}",
                    style: TextStyle(
                      fontSize: 27,
                      color: Color(int.parse("0x${counter.textColor!}")),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 25,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () async {
                      final result = await controller
                          .launchResetCounterDialog();
                      if (result == true) {
                        controller.resetCounter(counter);
                        controller.loadGroups();
                        await controller.playSound();
                      }
                    },
                    icon: Icon(Icons.refresh),
                    splashRadius: 20,
                  ),
                  SizedBox(width: 50),
                  PopupMenuButton<PopupMenuOption>(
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
                                  final newCounter = controller
                                      .duplicateCounter(counter);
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
                ],
              ),
            ),
            Positioned(
              right: 20,
              top: 0,
              bottom: 0,
              child: Row(
                children: [
                  Container(
                    height: 50,
                    width: 2,
                    color: Color(int.parse("0x${counter.textColor!}")),
                  ),
                  SizedBox(width: 8),
                  IconButton(
                    onPressed: () async {
                      controller.incrementCounter(counter);
                      controller.createAddHistory(
                        AddHistory(action: "+", counter: counter),
                      );
                      controller.loadGroups();
                      await controller.playSound();
                    },
                    icon: Icon(
                      Icons.add,
                      color: Color(int.parse("0x${counter.textColor!}")),
                    ),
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
