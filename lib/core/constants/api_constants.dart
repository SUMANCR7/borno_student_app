// API Configuration


class ApiConstants {
  static const String baseUrl =
      'https://jobs-task-api.bornocode.com/api/v1';

  static const String login = '/auth/login';

  static const String refresh = '/auth/refresh';

  static const String courses = '/courses';

  static String courseDetails(String id) => '/courses/$id';

  static String courseLessons(String id) => '/courses/$id/lessons';

  static String lessonPlayback(String id) =>
      '/lessons/$id/playback';


}
