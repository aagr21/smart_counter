import 'dart:io';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/domain/entities/group.dart';

abstract class ExportFileRepository {
  Future<File> generateExcelFile({
    required ExportResult exportResult,
    required Group group,
  });
}
