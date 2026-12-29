// Lesson Model

class LessonModel {
  final String id;
  final String courseId;
  final String title;
  final String type;
  final String content;
  final String? mediaId;
  final int durationSeconds;
  final int position;
  final bool isPreview;
  final bool isLocked;

  const LessonModel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.type,
    required this.content,
    this.mediaId,
    required this.durationSeconds,
    required this.position,
    required this.isPreview,
    required this.isLocked,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] ?? '',
      courseId: json['courseId'] ?? '',
      title: json['title'] ?? '',
      type: json['type'] ?? 'video',
      content: json['content'] ?? '',
      mediaId: json['mediaId'],
      durationSeconds: json['durationSeconds'] ?? 0,
      position: json['position'] ?? 0,
      isPreview: json['isPreview'] ?? false,
      isLocked: json['isLocked'] ?? false,
    );
  }
}