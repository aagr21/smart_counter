import 'package:get/get.dart';

import 'package:smart_counter/core/controllers/sound_controller.dart';
import 'package:smart_counter/data/datasources/local_datasource.dart';
import 'package:smart_counter/data/models/add_history_model.dart';
import 'package:smart_counter/data/models/counter_model.dart';
import 'package:smart_counter/data/models/flow_model.dart';
import 'package:smart_counter/data/models/group_model.dart';
import 'package:smart_counter/data/repositories_impl/add_histories_repository_impl.dart';
import 'package:smart_counter/data/repositories_impl/counters_repository_impl.dart';
import 'package:smart_counter/data/repositories_impl/export_file_repository_impl.dart';
import 'package:smart_counter/data/repositories_impl/flows_repository_impl.dart';
import 'package:smart_counter/data/repositories_impl/groups_repository_impl.dart';
import 'package:smart_counter/data/repositories_impl/share_repository_impl.dart';
import 'package:smart_counter/domain/repositories/add_histories_repository.dart';
import 'package:smart_counter/domain/repositories/counters_repository.dart';
import 'package:smart_counter/domain/repositories/export_file_repository.dart';
import 'package:smart_counter/domain/repositories/flows_repository.dart';
import 'package:smart_counter/domain/repositories/groups_repository.dart';
import 'package:smart_counter/domain/repositories/share_repository.dart';
import 'package:smart_counter/objectbox.g.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<LocalDatasource<GroupModel>>(
      () => LocalDatasource<GroupModel>(store: Get.find<Store>()),
    );
    Get.lazyPut<GroupsRepository>(
      () => GroupsRepositoryImpl(
        localDatasource: Get.find<LocalDatasource<GroupModel>>(),
      ),
    );
    Get.lazyPut<LocalDatasource<FlowModel>>(
      () => LocalDatasource<FlowModel>(store: Get.find<Store>()),
    );
    Get.lazyPut<FlowsRepository>(
      () => FlowsRepositoryImpl(
        localDatasource: Get.find<LocalDatasource<FlowModel>>(),
      ),
    );
    Get.lazyPut<LocalDatasource<CounterModel>>(
      () => LocalDatasource<CounterModel>(store: Get.find<Store>()),
    );
    Get.lazyPut<CountersRepository>(
      () => CountersRepositoryImpl(
        localDatasource: Get.find<LocalDatasource<CounterModel>>(),
      ),
    );
    Get.lazyPut<LocalDatasource<AddHistoryModel>>(
      () => LocalDatasource<AddHistoryModel>(store: Get.find<Store>()),
    );
    Get.lazyPut<AddHistoriesRepository>(
      () => AddHistoriesRepositoryImpl(
        localDatasource: Get.find<LocalDatasource<AddHistoryModel>>(),
      ),
    );
    Get.lazyPut<ShareRepository>(() => ShareRepositoryImpl());
    Get.lazyPut<ExportFileRepository>(() => ExportFileRepositoryImpl());
    Get.put<SoundController>(SoundController());
  }
}
