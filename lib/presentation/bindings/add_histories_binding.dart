import 'package:get/get.dart';

import 'package:smart_counter/domain/usecases/add_histories/create_add_history_usecase.dart';
import 'package:smart_counter/domain/usecases/add_histories/delete_add_history_usecase.dart';

class AddHistoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateAddHistoryUsecase>(
      () => CreateAddHistoryUsecase(repository: Get.find()),
    );
    Get.lazyPut<DeleteAddHistoryUsecase>(
      () => DeleteAddHistoryUsecase(repository: Get.find()),
    );
  }
}
