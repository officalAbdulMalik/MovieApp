import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/widgets/primary_image.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  final bool? isGrid;

  const MovieTile({super.key, required this.movie, this.isGrid = false});

  @override
  Widget build(BuildContext context) {
    print("Movie image ${movie.posterUrl}");
    return Container(
      height: 180.sp,
      width: 335.sp,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.sp)),
      child: Stack(
        children: [
          PrimaryImage(
            url: "https://image.tmdb.org/t/p/w500${movie.posterUrl}",
            radius: 10.sp,
          ),

          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.sp),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
              ),
            ),
          ),
          // Movie Info
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 20.sp),
              child: Text(
                movie.title,
                maxLines: isGrid == true ? 1 : 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: isGrid == true ? FontWeight.w500 : FontWeight.w700,
                  fontSize: isGrid == true ? 16.sp : 18.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
