import 'package:flutter/material.dart';

import '../app/app_theme.dart';

Widget sectionTitle(String title, String subtitle) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      title,
      style: const TextStyle(
        color: verde,
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    ),
    const SizedBox(height: 3),
    Text(
      subtitle,
      style: TextStyle(color: grafite.withOpacity(.55), fontSize: 12),
    ),
  ],
);
