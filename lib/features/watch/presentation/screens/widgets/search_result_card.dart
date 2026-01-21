import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/core/widgets/primary_image.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';

class SearchResultCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;
  final VoidCallback? onMorePressed;

  const SearchResultCard({
    super.key,
    required this.movie,
    this.onTap,
    this.onMorePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          children: [
            // Movie Poster
            PrimaryImage(
              url: "https://image.tmdb.org/t/p/w500${movie.posterUrl}",
              width: 130.sp,
              height: 100.sp,
              fit: BoxFit.cover,
              radius: 12.sp,
            ),
            10.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 6.sp),
                  // Genre/Description placeholder
                  Text(
                    'Movie',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppColors.textGrey),
                  ),
                ],
              ),
            ),
            
            IconButton(
              icon: Icon(Icons.more_horiz, color: AppColors.cyanColor),
              onPressed: onMorePressed,
            ),
          ],
        ),
      ),
    );
  }
}
