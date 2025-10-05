import 'package:dashboard/constants/font_size.dart';
import 'package:flutter/material.dart';

class ActiveCard extends StatelessWidget {
  final String name;
  final String role; // 👈 add this callback
  final String date; // 👈 add this callback

  const ActiveCard({
    super.key,
    required this.name,
    required this.role,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                date,
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: body2,
                ),
              ),
            ],
          ),

          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: sub_heading_2,
                      ),
                    ),
                    Text(
                      role,
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontSize: body2,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 6,),
                ClipOval(
                  child: Container(
                    width: 42,
                      color: Colors.blue[700],
                      child: Center(
                        child: Text(
                          name[0],
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: sub_heading_2,
                          ),
                        ),
                      ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
