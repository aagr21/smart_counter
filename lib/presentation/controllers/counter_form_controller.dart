import 'package:get/get.dart';

import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/entities/flow.dart';

/// Controlador responsable únicamente de la lógica de formularios
/// para crear y actualizar contadores
class CounterFormController extends GetxController {
  static CounterFormController get to => Get.find<CounterFormController>();

  // Estado para el formulario de agregar contador
  final _counterToAdd = Rx<Counter>(
    Counter(
      name: '',
      backgroundColor: 'FF303030',
      textColor: 'FFFFFFFF',
      value: 0,
      reset: 0,
      incremental: 1,
      decremental: 1,
    ),
  );

  // Estado para el formulario de actualizar contador
  final _counterToUpdate = Rx<Counter>(Counter());

  // Control de visibilidad de secciones avanzadas
  final _showMoreToAdd = false.obs;
  final _showMoreToUpdate = false.obs;

  // Getters
  Counter get counterToAdd => _counterToAdd.value;
  Counter get counterToUpdate => _counterToUpdate.value;
  bool get showMoreToAdd => _showMoreToAdd.value;
  bool get showMoreToUpdate => _showMoreToUpdate.value;

  // Validadores
  bool get isCounterToAddValid {
    return counterToAdd.backgroundColor!.isNotEmpty &&
        counterToAdd.textColor!.isNotEmpty &&
        counterToAdd.name!.isNotEmpty &&
        counterToAdd.value != null &&
        counterToAdd.reset != null &&
        counterToAdd.incremental != null &&
        counterToAdd.decremental != null &&
        counterToAdd.flow != null;
  }

  bool get isCounterToUpdateValid {
    return counterToUpdate.backgroundColor!.isNotEmpty &&
        counterToUpdate.textColor!.isNotEmpty &&
        counterToUpdate.name!.isNotEmpty &&
        counterToUpdate.value != null &&
        counterToUpdate.reset != null &&
        counterToUpdate.incremental != null &&
        counterToUpdate.decremental != null &&
        counterToUpdate.flow != null;
  }

  // Métodos de control de visibilidad
  void setShowMoreToAdd(bool value) {
    _showMoreToAdd.value = value;
  }

  void setShowMoreToUpdate(bool value) {
    _showMoreToUpdate.value = value;
  }

  // Métodos para formulario de agregar
  void setNameToAdd(String name) {
    _counterToAdd.value = counterToAdd.copyWith(name: name);
  }

  void setFlowToAdd(Flow flow) {
    _counterToAdd.value = counterToAdd.copyWith(flow: flow);
  }

  void setBackgroundColorToAdd(String backgroundColor) {
    _counterToAdd.value = counterToAdd.copyWith(
      backgroundColor: backgroundColor,
    );
  }

  void setTextColorToAdd(String textColor) {
    _counterToAdd.value = counterToAdd.copyWith(textColor: textColor);
  }

  void setValueToAdd(int? value) {
    if (value == null) {
      _counterToAdd.value = counterToAdd.copyWith(value: 0);
    } else {
      _counterToAdd.value = counterToAdd.copyWith(value: value);
    }
  }

  void setResetToAdd(int? reset) {
    if (reset == null) {
      _counterToAdd.value = counterToAdd.copyWith(reset: 0);
    } else {
      _counterToAdd.value = counterToAdd.copyWith(reset: reset);
    }
  }

  void setIncrementalToAdd(int? incremental) {
    if (incremental == null) {
      _counterToAdd.value = counterToAdd.copyWith(incremental: 1);
    } else {
      _counterToAdd.value = counterToAdd.copyWith(incremental: incremental);
    }
  }

  void setDecrementalToAdd(int? decremental) {
    if (decremental == null) {
      _counterToAdd.value = counterToAdd.copyWith(decremental: 1);
    } else {
      _counterToAdd.value = counterToAdd.copyWith(decremental: decremental);
    }
  }

  void resetFieldsCounterToAdd() {
    _counterToAdd.value = counterToAdd.copyWithoutFlow().copyWith(name: '');
  }

  // Métodos para formulario de actualizar
  void setCounterToUpdate(Counter counter) {
    _counterToUpdate.value = counter;
  }

  void setNameToUpdate(String name) {
    _counterToUpdate.value = counterToUpdate.copyWith(name: name);
  }

  void setFlowToUpdate(Flow flow) {
    _counterToUpdate.value = counterToUpdate.copyWith(flow: flow);
  }

  void setBackgroundColorToUpdate(String backgroundColor) {
    _counterToUpdate.value = counterToUpdate.copyWith(
      backgroundColor: backgroundColor,
    );
  }

  void setTextColorToUpdate(String textColor) {
    _counterToUpdate.value = counterToUpdate.copyWith(textColor: textColor);
  }

  void setValueToUpdate(int? value) {
    if (value == null) {
      _counterToUpdate.value = counterToUpdate.copyWith(value: 0);
    } else {
      _counterToUpdate.value = counterToUpdate.copyWith(value: value);
    }
  }

  void setResetToUpdate(int? reset) {
    if (reset == null) {
      _counterToUpdate.value = counterToUpdate.copyWith(reset: 0);
    } else {
      _counterToUpdate.value = counterToUpdate.copyWith(reset: reset);
    }
  }

  void setIncrementalToUpdate(int? incremental) {
    if (incremental == null) {
      _counterToUpdate.value = counterToUpdate.copyWith(incremental: 1);
    } else {
      _counterToUpdate.value = counterToUpdate.copyWith(incremental: incremental);
    }
  }

  void setDecrementalToUpdate(int? decremental) {
    if (decremental == null) {
      _counterToUpdate.value = counterToUpdate.copyWith(decremental: 1);
    } else {
      _counterToUpdate.value = counterToUpdate.copyWith(decremental: decremental);
    }
  }
}