import 'package:dashboard/constants/font_size.dart';
import 'package:flutter/material.dart';

import '../constants/size_config.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.blue[700]!,

        borderRadius: BorderRadius.circular(SizeConfig.screenWidth! * .019),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 8.5,
            ),
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: body1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
