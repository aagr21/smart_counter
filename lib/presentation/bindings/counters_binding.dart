import 'package:get/get.dart';

import 'package:smart_counter/domain/usecases/add_histories/create_add_history_usecase.dart';
import 'package:smart_counter/domain/usecases/add_histories/delete_add_history_usecase.dart';
import 'package:smart_counter/domain/usecases/counters/create_counter_usecase.dart';
import 'package:smart_counter/domain/usecases/counters/update_counter_usecase.dart';
import 'package:smart_counter/domain/usecases/flows/update_flow_usecase.dart';
import 'package:smart_counter/presentation/controllers/counter_form_controller.dart';
import 'package:smart_counter/presentation/controllers/counter_operations_controller.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';

class CountersBinding extends Bindings {
  @override
  void dependencies() {
    // Registrar casos de uso
    Get.lazyPut<CreateCounterUsecase>(
      () => CreateCounterUsecase(repository: Get.find()),
    );

    Get.lazyPut<UpdateCounterUsecase>(
      () => UpdateCounterUsecase(repository: Get.find()),
    );

    Get.lazyPut<UpdateFlowUsecase>(
      () => UpdateFlowUsecase(repository: Get.find()),
    );

    Get.lazyPut<CreateAddHistoryUsecase>(
      () => CreateAddHistoryUsecase(repository: Get.find()),
    );

    Get.lazyPut<DeleteAddHistoryUsecase>(
      () => DeleteAddHistoryUsecase(repository: Get.find()),
    );

    // Registrar controladores especializados
    Get.lazyPut<CounterFormController>(
      () => CounterFormController(),
    );

    Get.lazyPut<CounterOperationsController>(
      () => CounterOperationsController(
        createCounterUsecase: Get.find(),
        updateCounterUsecase: Get.find(),
        updateFlowUsecase: Get.find(),
        createAddHistoryUsecase: Get.find(),
        deleteAddHistoryUsecase: Get.find(),
      ),
    );

    // Registrar controlador principal
    Get.lazyPut<CountersController>(
      () => CountersController(),
    );
  }
}
