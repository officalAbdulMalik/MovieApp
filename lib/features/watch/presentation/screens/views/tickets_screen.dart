import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/tickets/date_selection_tile.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/tickets/seat_map_tile.dart';

class TicketsScreen extends StatefulWidget {
  final Movie movie;

  const TicketsScreen({super.key, required this.movie});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  String? _selectedDate;

  final List<String> _dates = ['5 Mar', '6 Mar', '7 Mar', '8 Mar', '9 Mar'];

  @override
  void initState() {
    super.initState();
    _selectedDate = _dates[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(
            Icons.chevron_left,
            color: AppColors.deepPurple,
            size: 28.sp,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              widget.movie.title,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              'In Theaters December 22, 2021',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: AppColors.cyanColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        child: SizedBox(
          width: double.infinity,
          height: 56.sp,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cyanColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.sp),
              ),
              elevation: 0,
            ),
            onPressed: () {
              // TODO: Handle select seats
            },
            child: Text(
              'Select Seats',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              24.verticalSpace,
              DateSelectionTile(
                dates: _dates,
                selectedDate: _selectedDate,
                onDateSelected: (date) {
                  setState(() {
                    _selectedDate = date;
                  });
                },
              ),
              32.verticalSpace,

              SizedBox(
                height: 300.sp,
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return 12.horizontalSpace;
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width * 0.65,
                      child: Padding(
                        padding: EdgeInsets.only(right: 12.sp),
                        child: SeatMapTile(movie: widget.movie),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
