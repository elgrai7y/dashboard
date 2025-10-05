import 'package:flutter/material.dart';

import '../../../../constants/font_size.dart';
import '../../../../constants/size_config.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_drawer.dart';

class RolesDashboard extends StatefulWidget {
  const RolesDashboard({super.key});

  @override
  State<RolesDashboard> createState() => _RolesDashboardState();
}

class _RolesDashboardState extends State<RolesDashboard> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  Widget _buildRoleCard({
    required String title,
    required String description,
    required String count,
    required Color color,
    required IconData icon,
    bool isSelected = false,
  }) {
    return Directionality(
      textDirection: TextDirection.rtl, // ✅ من اليمين لليسار

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // الأيقونة
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 14),

            // النصوص
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  ),
                ],
              ),
            ),

            // عدد الصلاحيات
            Text(
              count,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      key: scaffoldKey,
      drawer: const CustomDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomAppBar(
                title: "نظام صلاحيات المستخدمين",

                onMenuPressed: () {
                  scaffoldKey.currentState?.openDrawer();
                },
              ),
              Container(
                color: Colors.grey[50],
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "نظام صلاحيات المستخدمين",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: sub_heading_1,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      const Text(
                        "إدارة صلاحيات المستخدمين حسب نوع الحساب",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      const SizedBox(height: 16),

                      // الكروت
                      _buildRoleCard(
                        title: "طالب",
                        description: "مستخدم يمكنه أداء الدروس والاختبارات",
                        count: "٩ صلاحيات",
                        color: Colors.blue,
                        icon: Icons.school,
                        isSelected: true, // الكارد المختار
                      ),
                      _buildRoleCard(
                        title: "مدرس",
                        description:
                            "مستخدم يمكنه إنشاء الدروس وإدارة الاختبارات",
                        count: "١١ صلاحية",
                        color: Colors.green,
                        icon: Icons.menu_book,
                      ),
                      _buildRoleCard(
                        title: "ولي أمر",
                        description: "مستخدم يمكنه متابعة تقدم الطلاب",
                        count: "٧ صلاحيات",
                        color: Colors.orange,
                        icon: Icons.family_restroom,
                      ),
                      _buildRoleCard(
                        title: "مدير",
                        description: "مستخدم يمتلك صلاحيات كاملة في النظام",
                        count: "٣٢ صلاحية",
                        color: Colors.red,
                        icon: Icons.security,
                      ), const SizedBox(height: 20),

                      // 🔹 قسم صلاحيات الطالب
                      _permissionsSection("صلاحيات الطالب", [
                        "التقديم بالتكليفات",
                        "أداء الاختبارات",
                        "تسليم الواجبات",
                        "عرض الملف الشخصي",
                        "تقييم الكورسات",
                        "عرض الشهادات"
                      ], Colors.purple),

                      const SizedBox(height: 20),

                      // 🔹 قسم صلاحيات المدرس
                      _permissionsSection("صلاحيات المدرس", [
                        "إنشاء الكورسات",
                        "رفع المحتوى",
                        "تجميع الواجبات",
                        "عرض الإحصائيات",
                        "حذف الكورسات",
                        "إدارة التقييمات"
                      ], Colors.green),

                      const SizedBox(height: 20),

                      // 🔹 قسم صلاحيات ولي الأمر
                      _permissionsSection("صلاحيات ولي الأمر", [
                        "عرض درجات الطفل",
                        "عرض كورسات الطفل",
                        "عرض تقارير",
                        "التواصل مع المدرسين"
                      ], Colors.blue),

                      const SizedBox(height: 20),

                      // 🔹 قسم صلاحيات المدير
                      _permissionsSection("صلاحيات المدير", [
                        "إدارة المستخدمين",
                        "إدارة الكورسات",
                        "إدارة الإحصائيات",
                        "إدارة الصلاحيات",
                        "إعدادات النظام"
                      ], Colors.red),

                      const SizedBox(height: 20),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  // 🔹 ويدجت قسم الصلاحيات
  static Widget _permissionsSection(
      String title, List<String> permissions, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16,horizontal: 8),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title,
              style:
              TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
          const SizedBox(height: 10),
          ...permissions.map((p) => Card(
            color: Colors.grey[50],
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)),
            child:Directionality(
              textDirection: TextDirection.rtl,
              child: ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text(
                  p,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),

          )),
        ],
      ),
    );
  }
}
