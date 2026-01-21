import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/core/widgets/curve_line_painter.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';

class SeatMapTile extends StatelessWidget {
  final Movie movie;
  final bool isSelected;
  final VoidCallback? onTap;

  const SeatMapTile({
    super.key,
    required this.movie,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.sp),
            child: Row(
              
              children: [
                Text(
                  "13:30",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                9.horizontalSpace,
                Text(
                  'Cinetech + hall 1',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          12.verticalSpace,

         
          Column(
            children: [
          
              Container(
                padding: EdgeInsets.all(16.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.sp),
                  border: Border.all(color: AppColors.cyanColor, width: 1.sp),
                ),
                child: Column(
                  children: [
                    CustomPaint(
                      size: Size(180.sp, 20.h),
                      painter: ScreenCurvePainter(),
                    ),
                   
                    Column(
                      children: List.generate(9, (rowIndex) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 6.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(18, (colIndex) {
                              final seatIndex = rowIndex * 18 + colIndex;

                              final isAisle = _isAisleSeat(rowIndex, colIndex);
                              final isBooked = _isBookedSeat(seatIndex);
                              final isSeatSelected = _isSelectedSeat(seatIndex);

                              if (isAisle) {
                                return SizedBox(width: 10.sp, height: 10.sp);
                              }

                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 3.sp),
                                child: Container(
                                  width: 4.sp,
                                  height: 4.sp,
                                  decoration: BoxDecoration(
                                    color: isSeatSelected
                                        ? AppColors.cyanColor
                                        : isBooked
                                        ? Color(0xFFED5DBD)
                                        : AppColors.lightGrey
                                  ),
                                ),
                              );
                            }),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),

              12.verticalSpace,

              // Price Info
              Align(
                alignment: Alignment.topLeft,
                child: RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodySmall,
                    children: [
                      TextSpan(text: 'From '),
                      TextSpan(
                        text: '\$50',
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,),
                      ),
                      TextSpan(text: ' or '),
                      TextSpan(
                        text: '2500 bonus',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _isAisleSeat(int row, int col) {
    // Create vertical aisles at columns 4, 9, and 13
    if (col == 4 || col == 9 || col == 13) {
      return true;
    }

    // Create some strategic empty spaces in first few rows
    if (row < 3 && (col == 0 || col == 17)) {
      return true;
    }

    return false;
  }

  bool _isSelectedSeat(int seatIndex) {
    // Two seats selected in middle rows
    return seatIndex == 81 || seatIndex == 82;
  }

  bool _isBookedSeat(int index) {
    // Define booked seats pattern (around 30% of seats)
    final bookedSeats = {
      5,
      6,
      15,
      16,
      25,
      26,
      35,
      36,
      45,
      46,
      12,
      22,
      32,
      42,
      52,
      62,
      72,
      82,
      3,
      13,
      23,
      33,
      43,
      53,
      63,
      73,
      83,
      8,
      18,
      28,
      38,
      48,
      58,
      68,
      78,
      88,
      11,
      21,
      31,
      41,
      51,
      61,
      71,
      81,
      91,
      94,
      95,
      104,
      105,
    };
    return bookedSeats.contains(index);
  }
}

