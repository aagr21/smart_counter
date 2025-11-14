import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/presentation/controllers/counter_form_controller.dart';
import 'package:smart_counter/presentation/controllers/counter_operations_controller.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';
import 'package:smart_counter/presentation/pages/counters/sections/dialogs/add_counter_dialog.dart';
import 'package:smart_counter/presentation/pages/counters/sections/dialogs/reset_counter_dialog.dart';
import 'package:smart_counter/presentation/pages/counters/sections/dialogs/update_counter_dialog.dart';
import 'package:smart_counter/presentation/pages/groups/sections/dialogs/export_dialog.dart';

/// Controlador principal responsable únicamente de la gestión de vista
/// y coordinación entre otros controladores especializados
class CountersController extends GetxController {
  static CountersController get to => Get.find<CountersController>();

  // Estado de la vista
  final _group = Rxn<Group>();
  final _flows = <Flow>[].obs;
  final _counters = <Counter>[].obs;

  // Getters para acceso a datos de vista
  Group? get group => _group.value;
  List<Flow> get flows => _flows;
  List<Counter> get counters => _counters;

  // Referencias a controladores especializados
  CounterFormController get _formController => CounterFormController.to;
  CounterOperationsController get _operationsController =>
      CounterOperationsController.to;

  // Delegación a controladores especializados
  Counter get counterToAdd => _formController.counterToAdd;
  Counter get counterToUpdate => _formController.counterToUpdate;
  bool get isCounterToAddValid => _formController.isCounterToAddValid;
  bool get isCounterToUpdateValid => _formController.isCounterToUpdateValid;
  bool get showMoreToAdd => _formController.showMoreToAdd;
  bool get showMoreToUpdate => _formController.showMoreToUpdate;

  void setShowMoreToAdd(bool value) => _formController.setShowMoreToAdd(value);
  void setShowMoreToUpdate(bool value) =>
      _formController.setShowMoreToUpdate(value);

  /// Establece el grupo actual y actualiza la vista
  set group(Group? group) {
    _group.value = group;
    _updateViewData(group);
  }

  /// Actualiza los datos de la vista basados en el grupo actual
  void _updateViewData(Group? group) {
    if (group == null) return;

    _flows.clear();
    _flows.addAll(group.flows!);

    _counters.clear();
    final allCounters = <Counter>[];
    for (final flow in flows) {
      allCounters.addAll(flow.counters!);
    }
    allCounters.sort((a, b) => a.sortOrder!.compareTo(b.sortOrder!));
    _counters.value = allCounters;
  }

  // Gestión de diálogos
  Future<Counter?> launchAddCounterDialog() async {
    return await Get.dialog(AddCounterDialog());
  }

  Future<bool?> launchResetCounterDialog() async {
    return await Get.dialog<bool?>(ResetCounterDialog());
  }

  Future<Counter?> launchUpdateCounterDialog() async {
    return await Get.dialog<Counter?>(UpdateCounterDialog());
  }

  Future<ExportResult?> launchExportDialog() async {
    return await Get.dialog<ExportResult?>(ExportDialog());
  }

  // Delegación de métodos de formulario al controlador especializado
  void setNameToAdd(String name) => _formController.setNameToAdd(name);
  void setFlowToAdd(Flow flow) => _formController.setFlowToAdd(flow);
  void setBackgroundColorToAdd(String backgroundColor) =>
      _formController.setBackgroundColorToAdd(backgroundColor);
  void setTextColorToAdd(String textColor) =>
      _formController.setTextColorToAdd(textColor);
  void setValueToAdd(int? value) => _formController.setValueToAdd(value);
  void setResetToAdd(int? reset) => _formController.setResetToAdd(reset);
  void setIncrementalToAdd(int? incremental) =>
      _formController.setIncrementalToAdd(incremental);
  void setDecrementalToAdd(int? decremental) =>
      _formController.setDecrementalToAdd(decremental);
  void resetFieldsCounterToAdd() => _formController.resetFieldsCounterToAdd();

  void setCounterToUpdate(Counter counter) =>
      _formController.setCounterToUpdate(counter);
  void setNameToUpdate(String name) => _formController.setNameToUpdate(name);
  void setFlowToUpdate(Flow flow) => _formController.setFlowToUpdate(flow);
  void setBackgroundColorToUpdate(String backgroundColor) =>
      _formController.setBackgroundColorToUpdate(backgroundColor);
  void setTextColorToUpdate(String textColor) =>
      _formController.setTextColorToUpdate(textColor);
  void setValueToUpdate(int? value) => _formController.setValueToUpdate(value);
  void setResetToUpdate(int? reset) => _formController.setResetToUpdate(reset);
  void setIncrementalToUpdate(int? incremental) =>
      _formController.setIncrementalToUpdate(incremental);
  void setDecrementalToUpdate(int? decremental) =>
      _formController.setDecrementalToUpdate(decremental);

  // Delegación de operaciones al controlador especializado
  Counter createCounter(Counter counter) =>
      _operationsController.createCounter(counter);
  Counter updateCounter(Counter counter) =>
      _operationsController.updateCounter(counter);
  void updateFlow(Counter counter) =>
      _operationsController.updateFlow(counter, group!);
  void decrementCounter(Counter counter) =>
      _operationsController.decrementCounter(counter);
  void incrementCounter(Counter counter) =>
      _operationsController.incrementCounter(counter);
  void resetCounter(Counter counter) =>
      _operationsController.resetCounter(counter);
  Counter duplicateCounter(Counter counter) =>
      _operationsController.duplicateCounter(counter);
  void shiftFollowingCounters(Counter counter) =>
      _operationsController.shiftFollowingCounters(counter, counters);
  void createAddHistory(addHistory) =>
      _operationsController.createAddHistory(addHistory);
  void deleteAddHistory(addHistory) =>
      _operationsController.deleteAddHistory(addHistory);
  Future<void> playSound() async => await _operationsController.playSound();

  /// Recarga los grupos y actualiza la vista
  void loadGroups() {
    GroupsController.to.loadGroups();
    group = GroupsController.to.groups.firstWhere(
      (element) => element.id! == group!.id!,
    );
  }

  /// Comparte un grupo exportado
  /// Comparte un grupo exportado
  Future<void> shareGroup(ExportResult result, Group group) async {
    await GroupsController.to.shareGroup(result, group);
  }
}
