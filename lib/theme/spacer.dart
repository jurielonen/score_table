import 'package:flutter/material.dart';

class VSpacer {
  static Widget get small => const SizedBox(height: 8);
  static Widget get medium => const SizedBox(height: 16);
  static Widget get large => const SizedBox(height: 32);
}

class HSpacer {
  static Widget get small => const SizedBox(width: 8);
  static Widget get medium => const SizedBox(width: 16);
  static Widget get large => const SizedBox(width: 32);
}
