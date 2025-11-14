import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/core/utils/widgets/input_field.dart';
import 'package:smart_counter/core/utils/widgets/date_field.dart';
import 'package:smart_counter/core/utils/widgets/time_field.dart';
import 'package:smart_counter/presentation/pages/groups/widgets/list_numbers.dart';

class ExportDialog extends StatefulWidget {
  const ExportDialog({super.key});

  @override
  State<ExportDialog> createState() => _ExportDialogState();
}

class _ExportDialogState extends State<ExportDialog> {
  ExportResult exportResult = ExportResult(recorderAuthor: '');

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Exportar Datos en Excel',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),
              InputField(
                initialValue: exportResult.recorderAuthor,
                onChanged: (value) {
                  setState(() {
                    exportResult = exportResult.copyWith(recorderAuthor: value);
                  });
                },
                color: Colors.white,
                label: "Nombre del Aforador",
              ),
              SizedBox(height: 15),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                child: Text(
                  'Frecuencia en minutos',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
              ListNumbers(
                onSelected: (value) {
                  setState(() {
                    exportResult = exportResult.copyWith(frequency: value);
                  });
                },
              ),
              SizedBox(height: 15),
              DateField(
                label: "Fecha de Aforo",
                initialDate: exportResult.date,
                onDateSelected: (value) {
                  setState(() {
                    exportResult = exportResult.copyWith(date: value);
                  });
                },
              ),
              SizedBox(height: 15),
              TimeField(
                label: "Hora de inicio Aforo",
                initialTime: exportResult.startTime,
                onTimeSelected: (value) {
                  setState(() {
                    exportResult = exportResult.copyWith(startTime: value);
                  });
                },
              ),
              SizedBox(height: 15),
              TimeField(
                label: "Hora de fin Aforo",
                initialTime: exportResult.endTime,
                onTimeSelected: (value) {
                  setState(() {
                    exportResult = exportResult.copyWith(endTime: value);
                  });
                },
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
                    onPressed: exportResult.isValid
                        ? () {
                            Get.back(result: exportResult);
                          }
                        : null,
                    child: Text(
                      "Aceptar",
                      style: exportResult.isValid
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
    );
  }
}
