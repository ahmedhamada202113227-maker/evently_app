import 'package:flutter/material.dart';

extension AppRadius on Widget {
  Widget circularRadius(double radius) {
    return ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);
  }
}
