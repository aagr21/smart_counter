import 'package:get/get.dart';

import 'package:smart_counter/domain/usecases/groups/create_group_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/generate_excel_file_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/get_groups_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/update_group_usecase.dart';
import 'package:smart_counter/domain/usecases/share/share_file_usecase.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';

class GroupsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GetGroupsUsecase>(
      () => GetGroupsUsecase(repository: Get.find()),
    );

    Get.lazyPut<CreateGroupUsecase>(
      () => CreateGroupUsecase(repository: Get.find()),
    );
    Get.lazyPut<UpdateGroupUsecase>(
      () => UpdateGroupUsecase(repository: Get.find()),
    );
    Get.lazyPut<ShareFileUsecase>(
      () => ShareFileUsecase(repository: Get.find()),
    );
    Get.lazyPut<GenerateExcelFileUsecase>(
      () => GenerateExcelFileUsecase(repository: Get.find()),
    );
    Get.lazyPut<GroupsController>(
      () => GroupsController(
        getGroupsUsecase: Get.find(),
        createGroupUsecase: Get.find(),
        updateGroupUsecase: Get.find(),
        shareFileUsecase: Get.find(),
        generateExcelFileUsecase: Get.find(),
      ),
    );
  }
}
