import 'package:get/get.dart';

import 'package:smart_counter/core/utils/entities/export_result.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/usecases/groups/create_group_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/generate_excel_file_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/get_groups_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/update_group_usecase.dart';
import 'package:smart_counter/domain/usecases/share/share_file_usecase.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';
import 'package:smart_counter/presentation/controllers/flows_controller.dart';
import 'package:smart_counter/presentation/pages/groups/sections/dialogs/add_group_dialog.dart';
import 'package:smart_counter/presentation/pages/groups/sections/dialogs/export_dialog.dart';
import 'package:smart_counter/presentation/pages/groups/sections/dialogs/update_grid_count_group_dialog.dart';
import 'package:smart_counter/presentation/pages/groups/sections/dialogs/update_group_dialog.dart';

class GroupsController extends GetxController {
  static GroupsController get to => Get.find<GroupsController>();

  GroupsController({
    required GetGroupsUsecase getGroupsUsecase,
    required CreateGroupUsecase createGroupUsecase,
    required UpdateGroupUsecase updateGroupUsecase,
    required ShareFileUsecase shareFileUsecase,
    required GenerateExcelFileUsecase generateExcelFileUsecase,
  }) : _getGroupsUsecase = getGroupsUsecase,
       _createGroupUsecase = createGroupUsecase,
       _updateGroupUsecase = updateGroupUsecase,
       _shareFileUsecase = shareFileUsecase,
       _generateExcelFileUsecase = generateExcelFileUsecase;

  final GetGroupsUsecase _getGroupsUsecase;
  final CreateGroupUsecase _createGroupUsecase;
  final UpdateGroupUsecase _updateGroupUsecase;
  final ShareFileUsecase _shareFileUsecase;
  final GenerateExcelFileUsecase _generateExcelFileUsecase;

  final _groups = <Group>[].obs;
  List<Group> get groups => _groups;

  final _groupToAdd = Rx<Group>(
    Group(
      name: '',
      backgroundColor: 'FF303030',
      textColor: 'FFFFFFFF',
      gridCount: 1,
    ),
  );
  Group get groupToAdd => _groupToAdd.value;
  bool get isGroupToAddValid {
    return groupToAdd.backgroundColor!.isNotEmpty &&
        groupToAdd.textColor!.isNotEmpty &&
        groupToAdd.name!.isNotEmpty;
  }

  final _groupToUpdate = Rx<Group>(Group());
  Group get groupToUpdate => _groupToUpdate.value;
  bool get isGroupToUpdateValid {
    return groupToUpdate.backgroundColor!.isNotEmpty &&
        groupToUpdate.textColor!.isNotEmpty &&
        groupToUpdate.name!.isNotEmpty;
  }

  @override
  void onInit() {
    loadGroups();
    super.onInit();
  }

  void addGroup(Group group) {
    _createGroupUsecase(group);
  }

  void setBackgroundColorToAdd(String backgroundColor) {
    _groupToAdd.value = groupToAdd.copyWith(backgroundColor: backgroundColor);
  }

  void setTextColorToAdd(String textColor) {
    _groupToAdd.value = groupToAdd.copyWith(textColor: textColor);
  }

  void setNameToAdd(String name) {
    _groupToAdd.value = groupToAdd.copyWith(name: name);
  }

  void setBackgroundColorToUpdate(String backgroundColor) {
    _groupToUpdate.value = groupToUpdate.copyWith(
      backgroundColor: backgroundColor,
    );
  }

  void setTextColorToUpdate(String textColor) {
    _groupToUpdate.value = groupToUpdate.copyWith(textColor: textColor);
  }

  void setNameToUpdate(String name) {
    _groupToUpdate.value = groupToUpdate.copyWith(name: name);
  }

  void updateSortOrder(int oldIndex, int newIndex) {
    final group = (groups.removeAt(oldIndex)).copyWith(sortOrder: newIndex + 1);
    groups.insert(newIndex, group);
    _updateGroupUsecase(group);
    for (int i = 0; i < groups.length; i++) {
      if (i != newIndex) {
        final groupI = groups[i].copyWith(sortOrder: i + 1);
        _updateGroupUsecase(groupI);
      }
    }
    loadGroups();
  }

  void setGroupToUpdate(Group group) {
    _groupToUpdate.value = group;
  }

  void loadGroups() {
    _groups.clear();
    _groups.addAll(_getGroupsUsecase());
  }

  void selectGroup(Group group) {
    CountersController.to.group = group;
    FlowsController.to.group = group;
  }

  Future<Group?> launchAddGroupDialog() async {
    return await Get.dialog<Group?>(AddGroupDialog());
  }

  Future<int?> launchUpdateGridCountGroupDialog() async {
    return await Get.dialog<int>(UpdateGridCountGroupDialog());
  }

  Group updateGroup(Group group) {
    return _updateGroupUsecase(group);
  }

  Future<Group?> launchUpdateGroupDialog() async {
    return await Get.dialog<Group?>(UpdateGroupDialog());
  }

  void resetFieldsGroupToAdd() {
    _groupToAdd.value = groupToAdd.copyWith(name: '');
  }

  Future<void> shareGroup(ExportResult result, Group group) async {
    final file = await _generateExcelFileUsecase(
      exportResult: result,
      group: group,
    );
    await _shareFileUsecase(file.path);
  }

  Future<ExportResult?> launchExportDialog() async {
    return await Get.dialog<ExportResult?>(ExportDialog());
  }
}
