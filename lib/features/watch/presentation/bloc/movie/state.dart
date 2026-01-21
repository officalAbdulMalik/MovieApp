import 'package:equatable/equatable.dart';
import 'package:tentwenty_task/core/services/api_response_model.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';

abstract class MovieState extends Equatable {
  const MovieState();

  @override
  List<Object?> get props => [];
}

class MovieInitial extends MovieState {
  const MovieInitial();
}

class MovieLoading extends MovieState {
  const MovieLoading();
}

class MoviesLoaded extends MovieState {
  final List<Movie> movies;
  final bool hasMoreMovies;
  final int currentPage;
  final bool isLoadingMore;

  const MoviesLoaded({
    required this.movies,
    this.hasMoreMovies = true,
    this.currentPage = 1,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [movies, hasMoreMovies, currentPage, isLoadingMore];

  MoviesLoaded copyWith({
    List<Movie>? movies,
    bool? hasMoreMovies,
    int? currentPage,
    bool? isLoadingMore,
  }) {
    return MoviesLoaded(
      movies: movies ?? this.movies,
      hasMoreMovies: hasMoreMovies ?? this.hasMoreMovies,
      currentPage: currentPage ?? this.currentPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class MovieError extends MovieState {
  final String message;
  final ApiErrorType? errorType;
  final int? statusCode;

  const MovieError({
    required this.message,
    this.errorType,
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, errorType, statusCode];
}