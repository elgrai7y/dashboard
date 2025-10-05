import 'package:dashboard/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/font_size.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    Widget _buildMenuItem(
      IconData icon,
      String title,
      Color color,
      String route,
    ) {
      return ListTile(
        trailing: Icon(icon, color: color),
        title: Text(
          title,
          style: TextStyle(fontSize: body1, fontWeight: FontWeight.bold),
          textAlign: TextAlign.right,
        ),
        onTap: () {
          Navigator.pop(context); // يقفل الـ Drawer

          context.go(route);
        },
      );
    }

    return Drawer(
      child: Container(
        color: Colors.white,

        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // 🔹 Header
              ListTile(
                trailing: const Icon(
                  Icons.school,
                  color: Colors.purple,
                  size: 40,
                ),
                title: Text(
                  "لوحة التحكم",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: sub_heading_1,
                  ),
                  textAlign: TextAlign.right,
                ),
                subtitle: Text(
                  "الإدارة العامة",
                  style: TextStyle(fontSize: body1),
                  textAlign: TextAlign.right,
                ),
              ),

              /* 🔹 مرب
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: TextField(
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    hintText: "ابحث في المستخدمين...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    isDense: true,
                  ),
                ),
              ),*/
              const Divider(),

              // 🔹 عناصر المنيو
              Expanded(
                child: ListView(
                  children: [
                    _buildMenuItem(
                      Icons.home,
                      "لوحة التحكم",
                      Colors.blue,
                      AppRouter.kControlView,
                    ),
                    _buildMenuItem(
                      Icons.people,
                      "إدارة المستخدمين",
                      Colors.blue,
                      AppRouter.kManageUsers,
                    ),
                    _buildMenuItem(
                      Icons.person,
                      "إدارة المدرسين",
                      Colors.green,
                      AppRouter.kManageTeachers,
                    ),
                    _buildMenuItem(
                      Icons.school,
                      "إدارة الطلاب",
                      Colors.purple,
                      AppRouter.kManageStudents,
                    ),
                 /*   _buildMenuItem(
                      Icons.bar_chart,
                      "متابعة المبيعات والإحصائيات",
                      Colors.orange,
                      AppRouter.kControlView,
                    ),
                    _buildMenuItem(
                      Icons.star,
                      "إدارة التقييمات",
                      Colors.yellow[800]!,
                      AppRouter.kControlView,
                    ),*/
                    _buildMenuItem(
                      Icons.lock,
                      "نظام صلاحيات المستخدمين",
                      Colors.red,
                      AppRouter.kRolesPage,
                    ),
                    _buildMenuItem(
                      Icons.support_agent,
                      "مركز الدعم",
                      Colors.blue,
                      AppRouter.kSupportView,
                    ),
                  ],
                ),
              ),

              const Divider(),

              // 🔹 تسجيل الخروج
              ListTile(
                trailing: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  "تسجيل الخروج",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.right,
                ),
                onTap: () {
                  // TODO: تنفيذ تسجيل الخروج
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
