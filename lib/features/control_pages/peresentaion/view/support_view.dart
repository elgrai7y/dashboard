import 'package:dashboard/features/control_pages/peresentaion/view/widgets/ticket_card.dart';
import 'package:dashboard/features/control_pages/peresentaion/view/widgets/ticket_details.dart';
import 'package:flutter/material.dart';

import '../../../../constants/size_config.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_drawer.dart';

class SupportView extends StatefulWidget {
  const SupportView({super.key});

  @override
  State<SupportView> createState() => _SupportViewState();
}

class _SupportViewState extends State<SupportView> {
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
            children: [
              CustomAppBar(
                title: "مركز الدعم",

                onMenuPressed: () {
                  scaffoldKey.currentState?.openDrawer();
                },
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 العنوان + الأيقونة
                      IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.mark_unread_chat_alt,
                              color: Colors.blue,
                              size: 28,
                            ),
                            SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "مركز الدعم",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 4),
                                const Text(
                                  "إدارة التذاكر والرسائل",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 🔹 الكروت
                      SupportCard(
                        title: "إجمالي التذاكر",
                        number: "2",
                        color: Colors.blue.shade50,
                        icon: Icons.all_inbox,
                        textColor: Colors.blue.shade900,
                      ),
                      SupportCard(
                        title: "مفتوحة",
                        number: "0",
                        color: Colors.amber.shade50,
                        icon: Icons.access_time,
                        textColor: Colors.orange.shade800,
                      ),
                      SupportCard(
                        title: "قيد المعالجة",
                        number: "1",
                        color: Colors.red.shade50,
                        icon: Icons.settings,
                        textColor: Colors.red.shade700,
                      ),

                      SupportCard(
                        title: "إجمالي الرسائل",
                        number: "3",
                        color: Colors.purple.shade50,
                        icon: Icons.chat_bubble_outline,
                        textColor: Colors.purple.shade700,
                      ),
                      SupportCard(
                        title: "رسائل اليوم",
                        number: "3",
                        color: Colors.green.shade50,
                        icon: Icons.chat_bubble_outline,
                        textColor: Colors.green.shade300,
                      ),
                      SupportCard(
                        title: "رسائل الأسبوع",
                        number: "3",
                        color: Colors.green.shade50,
                        icon: Icons.chat_bubble_outline,
                        textColor: Colors.green.shade300,
                      ),

                      SupportCard(
                        title: "تم الحل",
                        number: "1",
                        color: Colors.green.shade500,
                        icon: Icons.check_circle_outline,
                        textColor: Colors.green.shade100,
                      ),
                      TicketCard(
                        title: "تيكت",
                        status: "تم الحل",
                        statusIcon: Icons.check_circle,
                        statusColor: Colors.green,
                        user: "يوسف حمدي",
                        date: "2025/09/11 07:30 م",
                        category: "technical",
                      ),
                      SizedBox(height: 8),
                      TicketDetailsSection(),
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

class SupportCard extends StatelessWidget {
  final String title;
  final String number;
  final Color color;
  final IconData icon;
  final Color textColor;

  const SupportCard({
    super.key,
    required this.title,
    required this.number,
    required this.color,
    required this.icon,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // العنوان + الأيقونة (على الشمال)
          Row(
            children: [
              Icon(icon, color: textColor),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          // الرقم (على اليمين)
          Text(
            number,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
