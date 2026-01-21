import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';

class PriceInfoTile extends StatelessWidget {
  final String price;
  final String seatsCount;

  const PriceInfoTile({
    super.key,
    required this.price,
    required this.seatsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          price,
          style: TextStyle(
            color: AppColors.deepPurple,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          seatsCount,
          style: TextStyle(
            color: Color(0xFF1FB4D4),
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
