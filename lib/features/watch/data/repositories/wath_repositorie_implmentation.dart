import 'dart:developer';

import 'package:tentwenty_task/core/constants/api_urls.dart';
import 'package:tentwenty_task/core/services/api.dart';
import 'package:tentwenty_task/core/services/api_response_model.dart';
import 'package:tentwenty_task/features/watch/data/model/movie_model.dart';
import 'package:tentwenty_task/features/watch/domain/repositories/watch_repositorie.dart';

class MovieRepositoryImpl implements MovieRepository {
  final DioApiService _apiService;

  MovieRepositoryImpl({DioApiService? apiService})
    : _apiService = apiService ?? DioApiService();

  Future<String> _getToken() async {
    return 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJhZTQ1MTViZjZhOWRkNjQzMjc4YTk3ZTZiMjkwMWMzNyIsIm5iZiI6MTc2ODkzNTA4Ny41NDIsInN1YiI6IjY5NmZjZWFmNTUyMzc3NzQyYmZlMTJlYyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.3W85PUvL1aaXhlEe0tHLXwBVMnLQnbKQ-xLXGU_Vnf4';
  }

  @override
  Future<ApiResponse<Map<String, dynamic>>> getMovies({int page = 1}) async {
    try {
      final token = await _getToken();
      final response = await _apiService.getRequest(
        '${ApiUrls.baseUrl}${ApiUrls.getMovies}?page=$page',
        token,
      );

      if (response.success && response.data != null) {
        final data = response.data['results'];
        log('response data: ${response.data}');
        final List<Movie> movies = (data as List)
            .map((json) => Movie.fromJson(json))
            .toList();

      Map<String, dynamic> map = {
          'movies': movies,
          'page': response.data['page'],
        };

        return ApiResponse.success(map, statusCode: response.statusCode);
      }

      return ApiResponse.error(
        response.message ?? 'Failed to fetch movies',
        statusCode: response.statusCode,
        errorType: response.errorType,
      );
    } catch (e) {
      return ApiResponse.error(
        'Unexpected error: $e',
        errorType: ApiErrorType.unknown,
      );
    }
  }


  // Get movie Images https://api.themoviedb.org/3/movie/{movie_id}/images

}
