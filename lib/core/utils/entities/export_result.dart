import 'package:flutter/material.dart' show TimeOfDay;

class ExportResult {
  final String? recorderAuthor;
  final int? frequency;
  final DateTime? date;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;

  ExportResult({
    this.recorderAuthor,
    this.frequency,
    this.date,
    this.startTime,
    this.endTime,
  });

  bool get isValid =>
      recorderAuthor != null &&
      frequency != null &&
      date != null &&
      startTime != null &&
      endTime != null;

  ExportResult copyWith({
    String? recorderAuthor,
    int? frequency,
    DateTime? date,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
  }) {
    return ExportResult(
      recorderAuthor: recorderAuthor ?? this.recorderAuthor,
      frequency: frequency ?? this.frequency,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }
}
