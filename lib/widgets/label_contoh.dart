import 'package:flutter/material.dart';
import 'package:teraslaris_app/theme/app_colors.dart';

class LabelContoh extends StatelessWidget {
  const LabelContoh({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.krem,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.info_outline, size: 14, color: AppColors.cokelat),
          SizedBox(width: 6),
          Text(
            'Ini data contoh',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.cokelat,
            ),
          ),
        ],
      ),
    );
  }
}