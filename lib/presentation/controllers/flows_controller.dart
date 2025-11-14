import 'package:get/get.dart';

import 'package:smart_counter/domain/entities/flow.dart';
import 'package:smart_counter/domain/entities/group.dart';
import 'package:smart_counter/domain/usecases/flows/create_flow_usecase.dart';
import 'package:smart_counter/domain/usecases/flows/update_flow_usecase.dart';
import 'package:smart_counter/domain/usecases/groups/update_group_usecase.dart';
import 'package:smart_counter/presentation/controllers/counters_controller.dart';
import 'package:smart_counter/presentation/controllers/groups_controller.dart';
import 'package:smart_counter/presentation/pages/flows/sections/dialogs/add_flow_dialog.dart';
import 'package:smart_counter/presentation/pages/flows/sections/dialogs/update_flow_dialog.dart';

class FlowsController extends GetxController {
  static FlowsController get to => Get.find<FlowsController>();

  FlowsController({
    required CreateFlowUsecase createFlowUsecase,
    required UpdateGroupUsecase updateGroupUsecase,
    required UpdateFlowUsecase updateFlowUsecase,
  }) : _createFlowUsecase = createFlowUsecase,
       _updateGroupUsecase = updateGroupUsecase,
       _updateFlowUsecase = updateFlowUsecase;

  final CreateFlowUsecase _createFlowUsecase;
  final UpdateGroupUsecase _updateGroupUsecase;
  final UpdateFlowUsecase _updateFlowUsecase;

  final _flows = <Flow>[].obs;
  List<Flow> get flows => _flows;

  final _flowToAdd = Rx<Flow>(Flow(name: ''));
  Flow get flowToAdd => _flowToAdd.value;

  final _flowToUpdate = Rx<Flow>(Flow());
  Flow get flowToUpdate => _flowToUpdate.value;

  final _group = Rx<Group>(Group(flows: []));
  Group get group => _group.value;
  set group(Group group) {
    _group.value = group;
    loadFlows();
  }

  @override
  void onInit() {
    loadFlows();
    super.onInit();
  }

  void loadFlows() {
    _flows.clear();
    _flows.addAll(group.flows!);
  }

  void setNameToAdd(String name) {
    _flowToAdd.value = flowToAdd.copyWith(name: name);
  }

  Future<Flow?> launchAddFlowDialog() async {
    return await Get.dialog<Flow?>(AddFlowDialog());
  }

  void resetFieldsFlowToAdd() {
    _flowToAdd.value = flowToAdd.copyWith(name: '');
  }

  void updateGroup(Flow flow) {
    _group.value = group.copyWith(flows: [...group.flows!, flow]);
    _group.value = _updateGroupUsecase(group);
  }

  Flow createFlow(Flow flow) {
    return _createFlowUsecase(flow);
  }

  void loadGroups() {
    GroupsController.to.loadGroups();
    _group.value = GroupsController.to.groups.firstWhere(
      (element) => element.id! == group.id!,
    );
  }

  void loadGroupOfCounters() {
    CountersController.to.group = group;
  }

  void setFlowToUpdate(Flow flow) {
    _flowToUpdate.value = flow;
  }

  Future<Flow?> launchUpdateFlowDialog() async {
    return await Get.dialog<Flow?>(UpdateFlowDialog());
  }

  Flow updateFlow(Flow flow) {
    return _updateFlowUsecase(flow);
  }

  void setNameToUpdate(String name) {
    _flowToUpdate.value = flowToUpdate.copyWith(name: name);
  }
}
