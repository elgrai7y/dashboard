import 'package:dashboard/constants/font_size.dart';
import 'package:flutter/material.dart';

class MainCard extends StatelessWidget {
  final String title;
  final String number; // 👈 add this callback
  final String icon; // 👈 add this callback
  final Color color; // 👈 add this callback

  const MainCard({
    super.key,
    required this.title,
    required this.number,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(left: BorderSide(color: color, width: 4)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(children: [Image.asset(icon, width: 50, height: 50)]),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: sub_heading_2,
                ),
              ),
              Text(
                number,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: sub_heading_2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
