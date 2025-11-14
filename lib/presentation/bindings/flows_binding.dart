import 'package:get/get.dart';

import 'package:smart_counter/domain/usecases/flows/create_flow_usecase.dart';
import 'package:smart_counter/domain/usecases/flows/get_flows_usecase.dart';
import 'package:smart_counter/domain/usecases/flows/update_flow_usecase.dart';
import 'package:smart_counter/presentation/controllers/flows_controller.dart';

class FlowsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateFlowUsecase>(
      () => CreateFlowUsecase(repository: Get.find()),
    );
    Get.lazyPut<GetFlowsUsecase>(() => GetFlowsUsecase(repository: Get.find()));
    Get.lazyPut<UpdateFlowUsecase>(
      () => UpdateFlowUsecase(repository: Get.find()),
    );
    Get.lazyPut<FlowsController>(
      () => FlowsController(
        createFlowUsecase: Get.find(),
        updateGroupUsecase: Get.find(),
        updateFlowUsecase: Get.find(),
      ),
    );
  }
}
