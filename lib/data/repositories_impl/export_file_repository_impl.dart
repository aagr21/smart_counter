import 'dart:io';

import 'package:flutter/services.dart';

import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';
import 'package:path_provider/path_provider.dart';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/export_file_repository.dart';

class ExportFileRepositoryImpl implements ExportFileRepository {
  @override
  Future<File> generateExcelFile({
    required ExportResult exportResult,
    required Group group,
  }) async {
    final Workbook workbook = Workbook();
    final List<Worksheet> sheets = generateWorksheets(workbook, group);
    await populateWorksheets(sheets, exportResult, group);
    final file = await createExcelFile(workbook, group);
    return file;
  }

  Future<File> createExcelFile(Workbook workbook, Group group) async {
    final directory = await getTemporaryDirectory();
    File file = File(
      '${directory.path}/${group.name!.replaceAll(':', '_').replaceAll('/', '_')}.xlsx',
    );
    final List<int> bytes = workbook.saveAsStream();
    file = await file.writeAsBytes(bytes);
    workbook.dispose();
    return file;
  }

  List<Worksheet> generateWorksheets(Workbook workbook, Group group) {
    final List<Worksheet> worksheets = [];
    for (final (i, flow) in group.flows!.indexed) {
      late Worksheet sheet;
      if (i == 0) {
        sheet = workbook.worksheets[0]..name = flow.name!;
      } else {
        sheet = workbook.worksheets.addWithName(flow.name!);
      }
      worksheets.add(sheet);
    }
    return worksheets;
  }

  Future<List<int>> loadLogoBytes(String path) async {
    final ByteData data = await rootBundle.load(path);
    return data.buffer.asUint8List();
  }

  Future<void> populateWorksheets(
    List<Worksheet> sheets,
    ExportResult exportResult,
    Group group,
  ) async {
    final startTime = DateTime(
      exportResult.date!.year,
      exportResult.date!.month,
      exportResult.date!.day,
      exportResult.startTime!.hour,
      exportResult.startTime!.minute,
    );
    final endTime = DateTime(
      exportResult.date!.year,
      exportResult.date!.month,
      exportResult.date!.day,
      exportResult.endTime!.hour,
      exportResult.endTime!.minute,
    );
    final List<int> bytesGAMSC = await loadLogoBytes(
      'assets/images/gamsc-logo.png',
    );
    final List<int> bytesSMTT = await loadLogoBytes(
      'assets/images/smtt-logo.png',
    );

    for (final (index, sheet) in sheets.indexed) {
      DateTime currentTime = startTime;
      final flow = group.flows![index];
      int i = 0;
      sheet.getRangeByName('A1')
        ..setValue(
          'SECRETARÍA MUNICIPAL DE TRÁNSITO Y TRANSPORTE\nDEPARAMENTO DE PLANIFICACIÓN DE PROGRAMAS Y PROYECTOS DE MOVILIDAD URBANA',
        )
        ..cellStyle.fontName = 'Arial Black'
        ..cellStyle.fontSize = 14
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.wrapText = true
        ..cellStyle.fontColorRgb = Color(0xFF92D050)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName(
          'A1:${String.fromCharCode('A'.codeUnitAt(0) + flow.counters!.length + 4)}6',
        )
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      final gamscPicture = sheet.pictures.addStream(2, 1, bytesGAMSC);
      gamscPicture.height = 70;
      gamscPicture.width = 170;
      final smttPicture = sheet.pictures.addStream(
        1,
        5 + flow.counters!.length,
        bytesSMTT,
      );
      smttPicture.height = 100;
      smttPicture.width = 100;

      sheet.getRangeByName(
          'A7:${String.fromCharCode('A'.codeUnitAt(0) + flow.counters!.length + 4)}8',
        )
        ..setValue('PLANILLA DE AFORO VEHICULAR')
        ..cellStyle.fontSize = 22
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFFABF8F)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();

      sheet.getRangeByName('A10')
        ..setValue('LOCALIZACIÓN')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;

      sheet.getRangeByName(
          'B10:${String.fromCharCode('B'.codeUnitAt(0) + 1 + flow.counters!.length)}10',
        )
        ..setValue(
          group.name!
              .toUpperCase()
              .replaceAll(RegExp(r'\d{2}/\d{2}/\d{4}'), '')
              .replaceAll(RegExp(r'\d{1,2}:\d{2}'), '')
              .replaceAll(RegExp(r'\bTURNO\b.*'), '')
              .replaceAll('TARDE', '')
              .replaceAll('MAÑANA', '')
              .replaceAll('AM', '')
              .replaceAll('PM', '')
              .replaceAll('A.M.', '')
              .replaceAll('P.M.', '')
              .trim(),
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();

      sheet.getRangeByName(
          '${String.fromCharCode('B'.codeUnitAt(0) + flow.counters!.length + 2)}10:${String.fromCharCode('B'.codeUnitAt(0) + flow.counters!.length + 2)}13',
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.wrapText = true
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge()
        ..setValue('ORIENTACIÓN DE CIRCULACIÓN');

      sheet.getRangeByName(
          '${String.fromCharCode('B'.codeUnitAt(0) + flow.counters!.length + 3)}10:${String.fromCharCode('B'.codeUnitAt(0) + flow.counters!.length + 3)}13',
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.wrapText = true
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();

      sheet.getRangeByName('A11')
        ..setValue('FECHA')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;

      sheet.getRangeByName(
          'B11:${String.fromCharCode(66 + flow.counters!.length + 1)}11',
        )
        ..setValue(
          DateFormat(
            "EEEE, d 'de' MMMM 'de' y",
            'es',
          ).format(exportResult.date!),
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.setRowHeightInPixels(12, 45);

      sheet.getRangeByName('A12')
        ..setValue('TURNO/HORARIO')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.fontSize = 9
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName('B12')
        ..setValue(
          '${DateFormat('HH:mm').format(startTime)} - ${DateFormat('HH:mm').format(endTime)}',
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.setColumnWidthInPixels(3, 100);
      sheet.getRangeByName('C12')
        ..setValue('CLIMA')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName('D12')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName('E12')
        ..setValue('DISTRITO')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName(
          'F12:${flow.counters!.length >= 3 ? '${String.fromCharCode(70 + flow.counters!.length - 3)}12' : 'F12'}',
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.getRangeByName('A13')
        ..setValue('AFORADOR')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName('B13:D13')
        ..setValue(exportResult.recorderAuthor!.toUpperCase())
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.getRangeByName('E13')
        ..setValue('FLUJO')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName(
          'F13:${flow.counters!.length >= 3 ? '${String.fromCharCode('F'.codeUnitAt(0) + flow.counters!.length - 3)}13' : 'F13'}',
        )
        ..setValue(flow.name!.toUpperCase())
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFD8E4BC)
        ..cellStyle.fontColorRgb = Color(0xFF1F497D)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.getRangeByName('A14:C14')
        ..setValue('FACTOR EQUIVALENCIA')
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF00B050)
        ..cellStyle.fontColorRgb = Color(0xFFFF0000)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.getRangeByName(
          'D14:${String.fromCharCode(68 + flow.counters!.length - 1)}14',
        )
        ..cellStyle.bold = true
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF00B050)
        ..cellStyle.fontColorRgb = Color(0xFFFF0000)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;

      sheet.setColumnWidthInPixels(1, 100);
      sheet.setColumnWidthInPixels(2, 100);
      sheet.getRangeByName('A15')
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..setValue('Hora Inicio');
      sheet.getRangeByName('B15')
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..setValue('Hora Final');
      sheet.getRangeByName('C15')
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..setValue('Carril');
      for (final (j, counter) in (flow.counters!).indexed) {
        sheet.getRangeByName('${String.fromCharCode(68 + j)}15')
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
          ..cellStyle.borders.all.lineStyle = LineStyle.thin
          ..setValue(counter.name!);
        int estimatedWidth = counter.name!.length + 8;
        sheet.setColumnWidthInPixels(4 + j, (estimatedWidth * 7 + 5));
      }
      final totalVehicleString = 'Vehículos Totales';
      sheet.getRangeByName(
          '${String.fromCharCode('A'.codeUnitAt(0) + 3 + flow.counters!.length)}15',
        )
        ..setValue(totalVehicleString)
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.setColumnWidthInPixels(
        4 + flow.counters!.length,
        (totalVehicleString.length * 7 + 20),
      );
      final totalEquivalentString = 'Total Equivalente';
      sheet.getRangeByName(
          '${String.fromCharCode('A'.codeUnitAt(0) + 4 + flow.counters!.length)}15',
        )
        ..setValue(totalEquivalentString)
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.setColumnWidthInPixels(
        5 + flow.counters!.length,
        (totalEquivalentString.length * 7 + 5),
      );
      while (currentTime.isBefore(endTime)) {
        final nextTime = currentTime.add(
          Duration(minutes: exportResult.frequency!),
        );
        sheet.getRangeByName('A${16 + i}')
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.borders.all.lineStyle = LineStyle.thin
          ..cellStyle.numberFormat = 'hh:mm'
          ..setDateTime(currentTime);

        sheet.getRangeByName('B${16 + i}')
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.borders.all.lineStyle = LineStyle.thin
          ..cellStyle.numberFormat = 'hh:mm'
          ..setDateTime(nextTime);
        sheet.getRangeByName('C${16 + i}')
          ..setValue(flow.name!)
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.borders.all.lineStyle = LineStyle.thin
          ..cellStyle.fontColorRgb = Color(0xFF0000FF);

        for (final (k, counter) in (flow.counters!).indexed) {
          final addHistories = counter.addHistories!.where(
            (history) =>
                history.createdAt!.isAfter(currentTime) &&
                history.createdAt!.isBefore(nextTime),
          );
          sheet.getRangeByName(
              '${String.fromCharCode('D'.codeUnitAt(0) + k)}${16 + i}',
            )
            ..setValue(addHistories.length)
            ..cellStyle.vAlign = VAlignType.center
            ..cellStyle.hAlign = HAlignType.center
            ..cellStyle.borders.all.lineStyle = LineStyle.thin;
        }
        final formulaVehicles =
            'SUM('
            '${String.fromCharCode('D'.codeUnitAt(0))}${16 + i}:'
            '${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length - 1)}${16 + i})';
        sheet.getRangeByName(
            '${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length)}${16 + i}',
          )
          ..setFormula(formulaVehicles)
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.borders.all.lineStyle = LineStyle.thin;

        final startColCode = 'D'.codeUnitAt(0);
        final formulaEquivalent = buildDynamicSumFormula(
          startColCode: 'D'.codeUnitAt(0), // Columna inicial ('D')
          factorRow: 14, // Fila de factores fijos (14)
          counterLength: flow.counters!.length,
          baseDataRow: 16, // Fila base de datos (16)
          i: i, // Índice actual (16 + i)
        );
        sheet.getRangeByName(
            '${String.fromCharCode(startColCode + flow.counters!.length + 1)}${16 + i}',
          )
          ..setFormula(formulaEquivalent)
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.borders.all.lineStyle = LineStyle.thin;

        currentTime = nextTime;
        i++;
      }
      sheet.getRangeByName('A${16 + i}:B${16 + i}')
        ..setValue('HORAS TOTAL')
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFF8DB4E2)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin
        ..merge();
      sheet.getRangeByName('C${16 + i}')
        ..cellStyle.numberFormat = 'h'
        ..setFormula('B${16 + i - 1}-A16')
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFFABF8F)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;

      for (final (j, _) in (flow.counters!).indexed) {
        sheet.getRangeByName(
            '${String.fromCharCode('D'.codeUnitAt(0) + j)}${16 + i}',
          )
          ..setFormula(
            'SUM(${String.fromCharCode('D'.codeUnitAt(0) + j)}16:${String.fromCharCode('D'.codeUnitAt(0) + j)}${16 + i - 1})',
          )
          ..cellStyle.vAlign = VAlignType.center
          ..cellStyle.hAlign = HAlignType.center
          ..cellStyle.backColorRgb = Color(0XFFEBF1DE)
          ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      }
      sheet.getRangeByName(
          '${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length)}${16 + i}',
        )
        ..setFormula(
          'SUM(${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length)}16:${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length)}${16 + i - 1})',
        )
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFEBF1DE)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
      sheet.getRangeByName(
          '${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length + 1)}${16 + i}',
        )
        ..setFormula(
          'SUM(${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length + 1)}16:${String.fromCharCode('D'.codeUnitAt(0) + flow.counters!.length + 1)}${16 + i - 1})',
        )
        ..cellStyle.vAlign = VAlignType.center
        ..cellStyle.hAlign = HAlignType.center
        ..cellStyle.backColorRgb = Color(0XFFFABF8F)
        ..cellStyle.borders.all.lineStyle = LineStyle.thin;
    }
  }

  String buildDynamicSumFormula({
    required int startColCode, // Ej: 'D'.codeUnitAt(0)
    required int factorRow, // Fila de factores (ej: 14)
    required int counterLength, // flow.counters!.length
    required int baseDataRow, // Fila base de datos (ej: 16)
    required int i, // Índice actual (16 + i)
  }) {
    if (counterLength == 0) return '';

    // 1. Generar condiciones NOT(ISBLANK) para las celdas de datos (16 + i)
    final conditions = List.generate(counterLength, (index) {
      final colLetter = String.fromCharCode(startColCode + index);
      return 'NOT(ISBLANK(${colLetter}14))';
    });

    final products = List.generate(counterLength, (index) {
      final colLetter = String.fromCharCode(startColCode + index);
      return '$colLetter${baseDataRow + i}*$colLetter$factorRow';
    }).join(',');

    final andConditions = conditions.join(',');

    return '=IF(AND($andConditions), SUM($products), "")';
  }
}
