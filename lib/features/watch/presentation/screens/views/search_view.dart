import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/cubit.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/state.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/views/movie_details_screen.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/movie_tile.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/search_result_card.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/search_text_field.dart';
import 'package:tentwenty_task/features/watch/presentation/screens/widgets/shimer_loading.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late ScrollController _scrollController;
  late TextEditingController _searchController;
  bool _isSearching = false;

  @override
  void initState() {
    _searchController = TextEditingController();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    context.read<MovieCubit>().getMovies();
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_isSearching &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100) {
      context.read<MovieCubit>().loadMoreMovies();
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
    });
    context.read<MovieCubit>().searchMovies(query);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            10.verticalSpace,
            // Search Input
            Padding(
              padding: EdgeInsets.all(16.sp),
              child: SearchTextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),
            ),
            if (!_isSearching)
              Expanded(
                child: BlocBuilder<MovieCubit, MovieState>(
                  builder: (context, state) {
                    // Loading State
                    if (state is MovieLoading) {
                      return ShimerGridLoading(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.7,
                      );
                    }

                    if (state is MovieError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 60.sp,
                              color: Colors.red,
                            ),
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
                                'No Movies Available',
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        );
                      }

                      return GridView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.symmetric(horizontal: 16.sp),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.sp,
                          mainAxisSpacing: 12.sp,
                          childAspectRatio: 1.63,
                        ),
                        itemCount:
                            state.movies.length + (state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          // Show loading indicator when loading more
                          if (index == state.movies.length) {
                            return Center(
                              child: SizedBox(
                                width: 24.sp,
                                height: 24.sp,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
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
                            child: MovieTile(movie: movie, isGrid: true),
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
              )
            else
              Expanded(
                child: BlocBuilder<MovieCubit, MovieState>(
                  builder: (context, state) {
                    if (state is MovieLoading) {
                      return ShimerGridLoading(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.7,
                      );
                    }

                    if (state is MovieError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 60.sp,
                              color: Colors.red,
                            ),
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

                      return Stack(
                        children: [
                          ListView(
                            padding: EdgeInsets.only(bottom: 20.sp),
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 16.sp,
                                  top: 16.sp,
                                  bottom: 12.sp,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Top Results',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                    SizedBox(height: 12.sp),
                                    Divider(
                                      color: Colors.grey[300],
                                      thickness: 1,
                                    ),
                                  ],
                                ),
                              ),

                              ...List.generate(state.movies.length, (index) {
                                final movie = state.movies[index];
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 20.sp,
                                  ),
                                  child: SearchResultCard(
                                    movie: movie,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MovieDetailsScreen(movie: movie),
                                        ),
                                      );
                                    },
                                    onMorePressed: () {},
                                  ),
                                );
                              }),
                            ],
                          ),
                        ],
                      );
                    }
                    return SizedBox.expand(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_outlined, size: 60.sp),
                            SizedBox(height: 20.sp),
                            Text(
                              'Search for movies',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
