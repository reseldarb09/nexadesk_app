import 'package:flutter/material.dart';

class IconHelper {
  static const Map<String, IconData> serviceIcons = {
    'plumbing': Icons.plumbing,
    'electrical': Icons.electrical_services,
    'cleaning': Icons.cleaning_services,
    'ac_repair': Icons.ac_unit,
    'carpentry': Icons.carpenter,
    'painting': Icons.format_paint,
    'it_support': Icons.computer,
    'moving': Icons.local_shipping,
  };

  static IconData getIcon(String key) {
    return serviceIcons[key] ?? Icons.handyman;
  }

  static String formatLabel(String key) {
    return key
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}