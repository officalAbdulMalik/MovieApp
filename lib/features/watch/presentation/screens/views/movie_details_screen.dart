import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/core/widgets/primary_image.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/views/tickets_screen.dart';

class MovieDetailsScreen extends StatelessWidget {
  final Movie movie;

  MovieDetailsScreen({super.key, required this.movie});

  final genres = ['Action', 'Thriller', 'Science', 'Fiction'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 410.sp,
                  child: PrimaryImage(
                    url: "https://image.tmdb.org/t/p/w500${movie.posterUrl}",
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 40.sp,
                  left: 16.sp,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          color: AppColors.white,
                          size: 24.sp,
                        ),
                        10.horizontalSpace,
                        Text(
                          'Watch',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.9),
                        ],
                      ),
                    ),
                    height: 120.sp,
                  ),
                ),
                Positioned(
                  top: 220.sp,
                  left: 16.sp,
                  right: 16.sp,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (movie.releaseDate != null)
                        Text(
                          'In Theaters ${movie.releaseDate}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(color: Colors.white),
                        ),
                    ],
                  ),
                ),
                Positioned(
                  top: 250.sp,
                  left: 16.sp,
                  right: 16.sp,
                  child: Column(
                    children: [
                      SizedBox(
                        width: 1.sw / 2 + 50.sp,
                        height: 52.sp,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF1FB4D4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.sp),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TicketsScreen(movie: movie),
                              ),
                            );
                          },
                          child: Text(
                            'Get Tickets',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ),
                      10.verticalSpace,
                      SizedBox(
                        width: 1.sw / 2 + 50.sp,
                        height: 52.sp,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: Color(0xFF1FB4D4),
                              width: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.sp),
                            ),
                          ),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.play_arrow,
                                color: AppColors.white,
                                size: 24.sp,
                              ),
                              8.horizontalSpace,
                              Text(
                                'Watch Trailer',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
           18.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 28.sp),
                  Text(
                    'Genres',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.deepPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  14.verticalSpace,
                  Wrap(
                    spacing: 8.sp,
                    runSpacing: 8.sp,
                    children: genres
                        .map(
                          (genre) => Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.sp,
                              vertical: 10.sp,
                            ),
                            decoration: BoxDecoration(
                              color: _getGenreColor(genres.indexOf(genre)),
                              borderRadius: BorderRadius.circular(20.sp),
                            ),
                            child: Text(
                              genre,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  37.verticalSpace,
                  Text(
                    'Overview',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.deepPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  14.verticalSpace,
                  Text(
                    movie.description ??
                        'As A Collection Of History\'s Worst Tyrants And Criminal Masterminds Gather To Plot A War To Wipe Out Millions, One Man Must Race Against Time To Stop Them. Discover The Origins Of The Very First Independent Intelligence Agency In The King\'s Man.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.textGrey),
                  ),
                  SizedBox(height: 24.sp),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getGenreColor(int index) {
    const colors = [
      Color(0xFF1FB4D4),
      Color(0xFFED5DBD),
      Color(0xFF443AA1),
      Color(0xFFB89D2E),
    ];
    return colors[index % colors.length];
  }
}
