import 'package:flutter/material.dart';

abstract class AppTextStyles {
  static const display = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    height: 1.08,
  );
  static const title = TextStyle(fontSize: 22, fontWeight: FontWeight.w800);
  static const subtitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    height: 1.45,
  );
  static const label = TextStyle(fontSize: 13, fontWeight: FontWeight.w700);
}
