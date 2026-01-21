import 'package:tentwenty_task/core/services/api_response_model.dart';

abstract class MovieRepository {
  Future<ApiResponse<Map<String, dynamic>>> getMovies({
    int page,

  });
  
}