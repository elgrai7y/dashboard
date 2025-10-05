import 'package:dashboard/features/control_pages/peresentaion/view/control_view.dart';
import 'package:dashboard/features/control_pages/peresentaion/view/manage_teachers.dart';
import 'package:dashboard/features/control_pages/peresentaion/view/support_view.dart';
import 'package:go_router/go_router.dart';

import 'features/control_pages/peresentaion/view/manage_students.dart';
import 'features/control_pages/peresentaion/view/manage_users.dart';
import 'features/control_pages/peresentaion/view/roles_pages.dart';

abstract class AppRouter {
  static const kControlView = '/controlView';
  static const kManageUsers = '/manageUsers';
  static const kManageTeachers = '/manageTeachers';
  static const kManageStudents = '/manageStudents';
  static const kRolesPage = '/rolesPage';
  static const kSupportView = '/supportView';


  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const ControlView()),
      GoRoute(path: '/controlView', builder: (context, state) => const ControlView()),
      GoRoute(path: '/manageUsers', builder: (context, state) => const ManageUsers()),
      GoRoute(path: '/manageTeachers', builder: (context, state) => const ManageTeachers()),
      GoRoute(path: '/manageStudents', builder: (context, state) => const ManageStudents()),
      GoRoute(path: '/rolesPage', builder: (context, state) => const RolesDashboard()),
      GoRoute(path: '/supportView', builder: (context, state) => const SupportView()),
    ],
  );
}
