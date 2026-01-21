import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/core/constants/images.dart';
import 'package:tentwenty_task/core/widgets/primary_image.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/views/watch_view.dart';

class Dashboard extends StatelessWidget {
  Dashboard({super.key});

  final ValueNotifier _currentIndex = ValueNotifier(1);

  final List<Widget> _pages = [
    Container(),
    WatchView(),
    Container(),
    Container(),
    
  ];

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: ValueListenableBuilder(
        valueListenable: _currentIndex,
        builder: (context, value, child) {
          return _pages[_currentIndex.value];
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: 25.sp,
          right: 25.sp,
          bottom: 15.sp,
          top: 15.sp,
        ),
        height: 80.sp,
        width: 375.sp,
        decoration: BoxDecoration(
          color: AppColors.deepPurple,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(27.sp),
            topRight: Radius.circular(27.sp),
          ),
        ),
        child: ValueListenableBuilder(
          valueListenable: _currentIndex,
          builder: (context, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navButton(
                  context,
                  icon: Images.dashboard,
                  label: 'Dashboard',
                  index: 0,
                  selectedIndex: value,
                  onTap: () {
                    _currentIndex.value = 0;
                  },
                ),
                _navButton(
                  context,
                  icon: Images.watch,
                  label: 'Watch',
                  index: 1,
                  selectedIndex: value,
                  onTap: () {
                    _currentIndex.value = 1;
                  },
                ),
                _navButton(
                  context,
                  icon: Images.library,
                  label: 'Library',
                  index: 2,
                  selectedIndex: value,
                  onTap: () {
                    _currentIndex.value = 2;
                  },
                ),
                _navButton(
                  context,
                  icon: Images.menu,
                  label: 'More',
                  index: 3,
                  selectedIndex: value,
                  onTap: () {
                    _currentIndex.value = 3;
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _navButton(
    BuildContext context, {
    required String icon,
    required String label,
    required int index,
    required int selectedIndex,
    required Function() onTap,
  }) => InkWell(
    onTap: onTap,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        PrimaryImage(
          url: icon,
          height: 18.sp,
          width: 18.sp,

          colors: selectedIndex == index
              ? AppColors.white
              : AppColors.iconColor,
        ),
        7.verticalSpace,
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Roboto',
            color: selectedIndex == index
                ? AppColors.primaryColor
                : AppColors.iconColor,
            fontSize: 10.sp,
            fontWeight: selectedIndex == index
                ? FontWeight.w400
                : FontWeight.w700,
          ),
        ),
        SizedBox(height: 5.sp),
      ],
    ),
  );
}
