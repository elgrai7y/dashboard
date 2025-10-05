import 'package:dashboard/constants/font_size.dart';
import 'package:dashboard/constants/images.dart';
import 'package:dashboard/widgets/Custom_bottom.dart';
import 'package:dashboard/widgets/custom_app_bar.dart';
import 'package:dashboard/widgets/custom_drawer.dart';
import 'package:dashboard/widgets/main_card.dart';
import 'package:dashboard/widgets/user_card.dart';
import 'package:flutter/material.dart';

import '../../../../constants/size_config.dart';

class ManageStudents extends StatefulWidget {
  const ManageStudents({super.key});

  @override
  State<ManageStudents> createState() => _ManageStudentsState();
}

class _ManageStudentsState extends State<ManageStudents> {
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
                title: "ادارة الطلاب",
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
                              "ادارة الطلاب",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: sub_heading_1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "ادارة وتتيع جميع الطلاب في المنصة",
                              style: TextStyle(
                                color: Colors.grey[800],
                                fontSize: body1,
                              ),
                            ),
                            SizedBox(height: 8),
                            Column(
                              children: [
                                MainCard(
                                  title: 'إجمالي الطلاب',
                                  number: "20",
                                  icon: user,
                                  color: Colors.blue[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'الطلاب النشطين',
                                  number: "80",
                                  icon: active_user,
                                  color: Colors.orange[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'المؤكدين',
                                  number: "15",
                                  icon: teacher,
                                  color: Colors.green[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'الطلاب الجدد',
                                  number: "5",
                                  icon: student,
                                  color: Colors.purple[700]!,
                                ),

                                SizedBox(height: 16),
                              ],
                            ),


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
