import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/theme/text_theme.dart';
import 'package:tentwenty_task/features/dashboard/dashborad.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/cubit.dart';
import 'package:tentwenty_task/injections.dart';

void main() {
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocProvider(
          create: (context) => getIt<MovieCubit>(),
          child: MaterialApp(
            title: 'Movie App',
            theme: ThemeData(
              fontFamily: 'Poppins',
              textTheme: textTheme,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
            home: Dashboard(),
          ),
        );

      },
    );
  }
}
