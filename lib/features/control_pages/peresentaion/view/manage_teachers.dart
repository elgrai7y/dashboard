import 'package:dashboard/constants/font_size.dart';
import 'package:dashboard/constants/images.dart';
import 'package:dashboard/widgets/Custom_bottom.dart';
import 'package:dashboard/widgets/custom_app_bar.dart';
import 'package:dashboard/widgets/custom_drawer.dart';
import 'package:dashboard/widgets/main_card.dart';
import 'package:dashboard/widgets/user_card.dart';
import 'package:flutter/material.dart';

import '../../../../constants/size_config.dart';

class ManageTeachers extends StatefulWidget {
  const ManageTeachers({super.key});

  @override
  State<ManageTeachers> createState() => _ManageTeachersState();
}

class _ManageTeachersState extends State<ManageTeachers> {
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
                title: "ادارة المدرسين",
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
                              "ادارة المدرسين",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: sub_heading_1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "ادارة وتتيع جميع المدرسين في المنصة",
                              style: TextStyle(
                                color: Colors.grey[800],
                                fontSize: body1,
                              ),
                            ),
                            SizedBox(height: 8),
                            Column(
                              children: [
                                MainCard(
                                  title: 'إجمالي المدرسين',
                                  number: "20",
                                  icon: user,
                                  color: Colors.blue[700]!,
                                ),
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'المدرسين النشطين',
                                  number: "80",
                                  icon: active_user,
                                  color: Colors.orange[700]!,
                                ),
                                SizedBox(height: 8),



                                MainCard(
                                  title: 'المؤكدين',
                                  number: "5",
                                  icon: student,
                                  color: Colors.purple[700]!,
                                ),

                                SizedBox(height: 16),
                              ],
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
