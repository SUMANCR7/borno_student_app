// Create Course Repository


import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import 'course_model.dart';

class CourseRepository {
  final ApiClient _apiClient;

  CourseRepository(this._apiClient);

  //====Method: Get Course
  
  Future<List<CourseModel>> getCourses({
    int page = 1,
    int limit = 20,
    String? search,
    String? category,
    String? level,
    String? status,
    String sort = 'newest',
  }) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.courses,
        queryParameters: {
          'page': page,
          'limit': limit,
          'q': search,
          'category': category,
          'level': level,
          'status': status,
          'sort': sort,
        }..removeWhere((key, value) => value == null || value == ''),
      );

      final List<dynamic> data = response.data['data'];

      return data
          .map(
            (json) => CourseModel.fromJson(
          json as Map<String, dynamic>,
        ),
      )
          .toList();
    } on DioException catch (e) {
      final data = e.response?.data;

      if (data is Map<String, dynamic>) {
        final error = data['error'];

        if (error is Map<String, dynamic>) {
          throw Exception(
            error['message'] ?? 'Unable to load courses.',
          );
        }
      }

      throw Exception('Unable to load courses. Please try again.');
    }
  }

  //====Method: Get Course Details

  Future<CourseModel> getCourseDetails(String id) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.courseDetails(id),
      );

      return CourseModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      final data = e.response?.data;

      if (data is Map<String, dynamic>) {
        final error = data['error'];

        if (error is Map<String, dynamic>) {
          throw Exception(
            error['message'] ?? 'Unable to load course details.',
          );
        }
      }

      throw Exception('Unable to load course details.');
    }
  }
}
