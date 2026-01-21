import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/core/constants/colors.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/cubit.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/state.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/views/movie_details_screen.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/views/search_view.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/movie_tile.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/shimer_loading.dart';

class WatchView extends StatefulWidget {
  const WatchView({super.key});

  @override
  State<WatchView> createState() => _WatchViewState();
}

class _WatchViewState extends State<WatchView> {
  late ScrollController _scrollController;
  bool _showSearch = false;

  @override
  void initState() {
    context.read<MovieCubit>().getMovies();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Trigger load more when reaching the end of scroll
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100) {
      context.read<MovieCubit>().loadMoreMovies();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _showSearch ? null : AppBar(
          surfaceTintColor: AppColors.white,
          toolbarHeight: 80.sp,
          backgroundColor: AppColors.white,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Watch', style: Theme.of(context).textTheme.bodyLarge),
              IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  setState(() {
                    _showSearch = !_showSearch;
                  });
                },
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: _showSearch
              ? SearchView()
              : BlocBuilder<MovieCubit, MovieState>(
            builder: (context, state) {
              if (state is MovieLoading) {
                return ShimerLoading();
              }

              if (state is MovieError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 60.sp, color: Colors.red),
                      SizedBox(height: 20.sp),
                      Text(
                        'Error',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      SizedBox(height: 10.sp),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(height: 20.sp),
                      ElevatedButton(
                        onPressed: () {
                          context.read<MovieCubit>().getMovies();
                        },
                        child: Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (state is MoviesLoaded) {
                if (state.movies.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.no_accounts, size: 60.sp),
                        SizedBox(height: 20.sp),
                        Text(
                          'No Movies Found',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  controller: _scrollController,
                  padding: EdgeInsets.only(
                    left: 20.sp,
                    right: 20.sp,
                    bottom: 10.sp,
                  ),
                  itemCount:
                      state.movies.length + (state.isLoadingMore ? 1 : 0),
                  separatorBuilder: (context, index) {
                    return 10.verticalSpace;
                  },
                  itemBuilder: (context, index) {
                    if (index == state.movies.length && state.isLoadingMore) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.sp),
                          child: SizedBox(
                            width: 24.sp,
                            height: 24.sp,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          ),
                        ),
                      );
                    }

                    final movie = state.movies[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                MovieDetailsScreen(movie: movie),
                          ),
                        );
                      },
                      child: MovieTile(movie: movie),
                    );
                  },
                );
              }

              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.movie_creation_outlined, size: 60.sp),
                    SizedBox(height: 20.sp),
                    Text(
                      'No movies loaded',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
