import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';

class DateSelectionTile extends StatelessWidget {
  final List<String> dates;
  final String? selectedDate;
  final Function(String) onDateSelected;

  const DateSelectionTile({
    super.key,
    required this.dates,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: AppColors.deepPurple,
            fontWeight: FontWeight.w600,
          ),
        ),
        16.verticalSpace,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: List.generate(dates.length, (index) {
              final date = dates[index];
              final isSelected = selectedDate == date;
              return Padding(
                padding: EdgeInsets.only(right: 12.sp),
                child: GestureDetector(
                  onTap: () => onDateSelected(date),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.sp,
                      vertical: 8.sp,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.cyanColor : AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(10.sp),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.cyanColor.withOpacity(0.4),
                                blurRadius: 12.sp,
                                spreadRadius: 0,
                                offset: Offset(0, 0),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      date,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: isSelected ? AppColors.white : AppColors.deepPurple,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
