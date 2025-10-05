import 'package:flutter/material.dart';
const Color primary_orange =Color(0xFFF16331);
const Color gray1 =Color(0xFF555555);
const Color gray2 =Color(0xFF888888);
const Color gray3 =Color(0xFFA5A5A5);
const Color gray4 =Color(0xFFE5E5E5);
const Color gray5 =Color(0xFFF7F7F7);
const Color orange1 =Color(0xFFFFD1C2);
const Color orange2 =Color(0xffFFECE9);
const Color orange3 =Color(0xffFFF9F8);
const Color brown =Color(0xFF381C12);
const Color yellow =Color(0xFFFEB600);
const Color red =Color(0xFFDB0000);
const Color green =Color(0xFF00D539);

final LinearGradient primaryGradient = LinearGradient(
  colors: [
    primary_orange.withOpacity(.95),
    const Color(0xffEA460F).withOpacity(1),
  ],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);