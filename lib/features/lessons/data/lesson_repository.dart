// Lesson Repository

import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import 'lesson_model.dart';
import 'lesson_playback_model.dart';

class LessonRepository {
  final ApiClient _apiClient;

  LessonRepository(this._apiClient);

  //== Get Lesson
  Future<List<LessonModel>> getLessons(String courseId) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.courseLessons(courseId),
      );

      final List<dynamic> data = response.data['data'];

      final lessons = data
          .map((json) => LessonModel.fromJson(json as Map<String, dynamic>))
          .toList();

      lessons.sort((a, b) => a.position.compareTo(b.position));

      return lessons;
    } on DioException catch (e) {
      final data = e.response?.data;

      if (data is Map<String, dynamic>) {
        final error = data['error'];

        if (error is Map<String, dynamic>) {
          throw Exception(error['message'] ?? 'Unable to load lessons.');
        }
      }

      throw Exception('Unable to load lessons. Please try again.');
    }
  }

  //=== Get Lesson Playbback
  Future<LessonPlaybackModel> getLessonPlayback(String lessonId) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.lessonPlayback(lessonId),
      );

      return LessonPlaybackModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      final data = e.response?.data;

      if (data is Map<String, dynamic>) {
        final error = data['error'];

        if (error is Map<String, dynamic>) {
          throw Exception(error['message'] ?? 'Unable to load video.');
        }
      }

      throw Exception('Unable to load video. Please try again.');
    }
  }
}


