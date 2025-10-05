import 'package:dashboard/constants/font_size.dart';
import 'package:dashboard/constants/images.dart';
import 'package:dashboard/widgets/Custom_bottom.dart';
import 'package:dashboard/widgets/custom_app_bar.dart';
import 'package:dashboard/widgets/custom_drawer.dart';
import 'package:dashboard/widgets/main_card.dart';
import 'package:dashboard/widgets/user_card.dart';
import 'package:flutter/material.dart';

import '../../../../constants/size_config.dart';

class ManageUsers extends StatefulWidget {
  const ManageUsers({super.key});

  @override
  State<ManageUsers> createState() => _ManageUsersState();
}

class _ManageUsersState extends State<ManageUsers> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      key: scaffoldKey,

      drawer: const CustomDrawer(),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,

            children: [
              CustomAppBar(
                title: "ادارة المستخدمين",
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "ادارة المستخدمين",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: sub_heading_1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "اضافة وتعديل وادارة جميع المستخدمين",
                              style: TextStyle(
                                color: Colors.grey[800],
                                fontSize: body1,
                              ),
                            ),
                            SizedBox(height: 8),
                            Column(
                              children: [
                                MainCard(
                                  title: 'إجمالي المستخدمين',
                                  number: "20",
                                  icon: user,
                                  color: Colors.blue[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'المستخدمين النشطين',
                                  number: "80",
                                  icon: active_user,
                                  color: Colors.orange[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'المدرسيين',
                                  number: "15",
                                  icon: teacher,
                                  color: Colors.green[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'الطلاب',
                                  number: "5",
                                  icon: student,
                                  color: Colors.purple[700]!,
                                ),

                                SizedBox(height: 16),
                              ],
                            ),
                            SizedBox(height: 4),
                            Container(
                              color: Colors.white,
                              padding: EdgeInsets.symmetric(
                                vertical: 18,
                                horizontal: 12,
                              ),
                              child: Column(
                                children: [
                                  TextField(
                                    textAlign: TextAlign.right,
                                    decoration: InputDecoration(
                                      hintText: "... ابحث في المستخدمين",
                                      prefixIcon: const Icon(Icons.search),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      isDense: true,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  CustomButtom(text: 'اضافة مستخدم جديد  +'),
                                ],
                              ),
                            ),
                            SizedBox(height: 12),

                            UserCard(
                              name: "youssif hamdy",
                              username: "youssifh121@",
                              email: "youssifhamdy12124@gmail.com",
                              phone: "01209595733",
                              date: "2025/05/15",
                              status: "نشط",
                              role: "مدرس",
                              onDelete: () => print("حذف"),
                              onEdit: () => print("تعديل"),
                              onStar: () => print("تقييم"),
                              onView: () => print("عرض"),
                            ),
                          ],
                        ),
                      ),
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
}
