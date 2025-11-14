import 'package:get/get.dart';

import 'package:smart_counter/core/controllers/sound_controller.dart';
import 'package:smart_counter/domain/entities/add_history.dart';
import 'package:smart_counter/domain/entities/counter.dart';
import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/usecases/add_histories/create_add_history_usecase.dart';
import 'package:smart_counter/domain/usecases/add_histories/delete_add_history_usecase.dart';
import 'package:smart_counter/domain/usecases/counters/create_counter_usecase.dart';
import 'package:smart_counter/domain/usecases/counters/update_counter_usecase.dart';
import 'package:smart_counter/domain/usecases/flows/update_flow_usecase.dart';

/// Controlador responsable únicamente de las operaciones de negocio
/// sobre los contadores (crear, actualizar, incrementar, decrementar, etc.)
class CounterOperationsController extends GetxController {
  static CounterOperationsController get to => Get.find<CounterOperationsController>();

  final CreateCounterUsecase _createCounterUsecase;
  final UpdateCounterUsecase _updateCounterUsecase;
  final UpdateFlowUsecase _updateFlowUsecase;
  final CreateAddHistoryUsecase _createAddHistoryUsecase;
  final DeleteAddHistoryUsecase _deleteAddHistoryUsecase;

  CounterOperationsController({
    required CreateCounterUsecase createCounterUsecase,
    required UpdateCounterUsecase updateCounterUsecase,
    required UpdateFlowUsecase updateFlowUsecase,
    required CreateAddHistoryUsecase createAddHistoryUsecase,
    required DeleteAddHistoryUsecase deleteAddHistoryUsecase,
  })  : _createCounterUsecase = createCounterUsecase,
        _updateCounterUsecase = updateCounterUsecase,
        _updateFlowUsecase = updateFlowUsecase,
        _createAddHistoryUsecase = createAddHistoryUsecase,
        _deleteAddHistoryUsecase = deleteAddHistoryUsecase;

  /// Crea un nuevo contador
  Counter createCounter(Counter counter) {
    return _createCounterUsecase(counter);
  }

  /// Actualiza un contador existente
  Counter updateCounter(Counter counter) {
    return _updateCounterUsecase(counter);
  }

  /// Actualiza el flow asociado al contador
  void updateFlow(Counter counter, Group group) {
    Flow flow = counter.flow!.copyWith(
      counters: [...counter.flow!.counters!, counter],
      group: group.copyWith(flows: []),
    );
    flow = _updateFlowUsecase(flow);
  }

  /// Incrementa el valor del contador
  void incrementCounter(Counter counter) {
    final updatedCounter = counter.copyWith(
      value: counter.value! + counter.incremental!,
    );
    _updateCounterUsecase(updatedCounter);
  }

  /// Decrementa el valor del contador
  void decrementCounter(Counter counter) {
    final updatedCounter = counter.copyWith(
      value: counter.value! - counter.decremental!,
    );
    _updateCounterUsecase(updatedCounter);
  }

  /// Resetea el contador a su valor de reset
  void resetCounter(Counter counter) {
    final updatedCounter = counter.copyWith(value: counter.reset);
    _updateCounterUsecase(updatedCounter);
  }

  /// Duplica un contador existente
  Counter duplicateCounter(Counter counter) {
    final newCounter = counter.copyWithoutId().copyWith(
      sortOrder: counter.sortOrder! + 1,
    );
    return _createCounterUsecase(newCounter);
  }

  /// Ajusta el orden de los contadores siguientes
  void shiftFollowingCounters(Counter counter, List<Counter> allCounters) {
    for (Counter currentCounter in allCounters) {
      if (currentCounter.sortOrder! >= counter.sortOrder!) {
        final updatedCounter = currentCounter.copyWith(
          sortOrder: currentCounter.sortOrder! + 1,
        );
        _updateCounterUsecase(updatedCounter);
      }
    }
  }

  /// Crea un historial de adición
  void createAddHistory(AddHistory addHistory) {
    _createAddHistoryUsecase(addHistory);
  }

  /// Elimina un historial de adición
  void deleteAddHistory(AddHistory addHistory) {
    _deleteAddHistoryUsecase(addHistory);
  }

  /// Reproduce sonido de interacción
  Future<void> playSound() async {
    await SoundController.to.playSound();
  }
}