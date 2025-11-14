import 'dart:io';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/repositories/export_file_repository.dart';

class GenerateExcelFileUsecase {
  final ExportFileRepository _repository;

  GenerateExcelFileUsecase({required ExportFileRepository repository})
    : _repository = repository;

  Future<File> call({
    required ExportResult exportResult,
    required Group group,
  }) async {
    return await _repository.generateExcelFile(
      exportResult: exportResult,
      group: group,
    );
  }
}
