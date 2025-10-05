import 'package:dashboard/constants/font_size.dart';
import 'package:dashboard/constants/images.dart';
import 'package:dashboard/features/control_pages/peresentaion/view/widgets/active_card.dart';
import 'package:dashboard/widgets/custom_app_bar.dart';
import 'package:dashboard/widgets/custom_drawer.dart';
import 'package:dashboard/widgets/main_card.dart';
import 'package:flutter/material.dart';

import '../../../../constants/size_config.dart';

class ControlView extends StatefulWidget {
  const ControlView({super.key});

  @override
  State<ControlView> createState() => _ControlViewState();
}

class _ControlViewState extends State<ControlView> {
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
                title: "لوحة التحكم",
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
                              "مرحبا بك في لوحة التحكم",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: sub_heading_1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "ادارة شاملة لمنصتك التعليمية",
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
                                SizedBox(height: 8),

                                MainCard(
                                  title: 'المستخدمين النشطين',
                                  number: "80",
                                  icon: active_user,
                                  color: Colors.orange[700]!,
                                ),
                                SizedBox(height: 16),
                                Container(
                                  color: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 12,
                                  ),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            "النشاط الاخير",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: sub_heading_2,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8),
                                      ActiveCard(
                                        name: "Yousif Hamdy",
                                        role: "ادمن",
                                        date: "2025/16/9",
                                      ),
                                      SizedBox(height: 4),
                                      ActiveCard(
                                        name: "Yousif Hamdy",
                                        role: "ادمن",
                                        date: "2025/16/9",
                                      ),
                                      SizedBox(height: 4),
                                      ActiveCard(
                                        name: "Yousif Hamdy",
                                        role: "ادمن",
                                        date: "2025/16/9",
                                      ),
                                      SizedBox(height: 4),
                                      ActiveCard(
                                        name: "Yousif Hamdy",
                                        role: "ادمن",
                                        date: "2025/16/9",
                                      ),
                                      SizedBox(height: 4),
                                    ],
                                  ),
                                ),
                              ],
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
