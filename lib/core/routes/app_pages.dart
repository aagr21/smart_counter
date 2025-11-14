import 'package:get/get.dart';
import 'package:smart_counter/presentation/bindings/add_histories_binding.dart';

import 'package:smart_counter/presentation/bindings/counters_binding.dart';
import 'package:smart_counter/presentation/bindings/flows_binding.dart';
import 'package:smart_counter/presentation/bindings/groups_binding.dart';
import 'package:smart_counter/presentation/pages/counters/counters_page.dart';
import 'package:smart_counter/presentation/pages/flows/flows_page.dart';
import 'package:smart_counter/presentation/pages/groups/groups_page.dart';
import 'package:smart_counter/core/routes/app_routes.dart';

abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.groups,
      page: () => const GroupsPage(),
      bindings: [
        GroupsBinding(),
        CountersBinding(),
        FlowsBinding(),
        AddHistoriesBinding(),
      ],
      transition: Transition.leftToRight,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.counters,
      page: () => const CountersPage(),
      binding: CountersBinding(),
      transition: Transition.leftToRight,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.flows,
      page: () => const FlowsPage(),
      binding: FlowsBinding(),
      transition: Transition.leftToRight,
      transitionDuration: const Duration(milliseconds: 500),
    ),
  ];
}
