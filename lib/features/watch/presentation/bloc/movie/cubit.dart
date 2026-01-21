import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';
import 'package:tentwenty_task/features/watch/domain/repositories/watch_repositorie.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/state.dart';

class MovieCubit extends Cubit<MovieState> {
  final MovieRepository _repository;
  int _currentPage = 1;
  bool _hasMore = true;
  List<Movie> _allMovies = [];

  MovieCubit({required MovieRepository repository})
    : _repository = repository,
      super(const MovieInitial());

  Future<void> getMovies({int? page}) async {
    emit(const MovieLoading());

    _hasMore = true;

    final response = await _repository.getMovies(page: _currentPage);

    if (response.success && response.data != null) {
      final movies = response.data?['movies'] as List<Movie>;

      _currentPage = response.data?['page'] ?? 1;
      _allMovies = movies;

      if (movies.isEmpty) {
        emit(
          const MoviesLoaded(movies: [], hasMoreMovies: false, currentPage: 1),
        );
      } else {
        emit(MoviesLoaded(movies: movies, hasMoreMovies: true, currentPage: 1));
      }
    } else {
      emit(
        MovieError(
          message: response.message ?? 'Failed to load movies',
          errorType: response.errorType,
          statusCode: response.statusCode,
        ),
      );
    }
  }

  Future<void> loadMoreMovies({int? page}) async {
    if (state is! MoviesLoaded) return;

    final currentState = state as MoviesLoaded;
    if (currentState.isLoadingMore || !currentState.hasMoreMovies) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final response = await _repository.getMovies(page: _currentPage + 1);

    if (response.success && response.data != null) {
      final movies = response.data?['movies'] as List<Movie>;
      _currentPage = response.data?['page'] ?? 1;
      final allMovies = [...currentState.movies, ...movies];
      _allMovies = allMovies;

      emit(
        currentState.copyWith(
          movies: allMovies,
          hasMoreMovies: movies.isNotEmpty,
          currentPage: currentState.currentPage + 1,
          isLoadingMore: false,
        ),
      );
    } else {
      // On error, revert to previous state
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  /// Search/Filter movies by query
  void searchMovies(String query) {
    if (state is! MoviesLoaded) return;

    final currentState = state as MoviesLoaded;

    if (query.isEmpty) {
      // Reset to all movies if query is empty
      emit(currentState.copyWith(movies: _allMovies));
      return;
    }

    // Filter movies based on query
    final filteredMovies = _allMovies
        .where((movie) =>
            movie.title.toLowerCase().contains(query.toLowerCase()) ||
            (movie.description?.toLowerCase().contains(query.toLowerCase()) ??
                false))
        .toList();

    emit(currentState.copyWith(movies: filteredMovies));
  }

  /// Refresh movies (reset to initial state)
  Future<void> refreshMovies() async {
    await getMovies();
  }
}
