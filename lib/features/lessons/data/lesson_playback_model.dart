// Playback Model


class LessonPlaybackModel {
  final String lessonId;
  final String kind;
  final String mimeType;
  final String url;
  final String? hlsUrl;
  final int durationSeconds;
  final int resumeAtSeconds;
  final String? urlExpiresAt;

  const LessonPlaybackModel({
    required this.lessonId,
    required this.kind,
    required this.mimeType,
    required this.url,
    this.hlsUrl,
    required this.durationSeconds,
    required this.resumeAtSeconds,
    this.urlExpiresAt,
  });

  factory LessonPlaybackModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return LessonPlaybackModel(
      lessonId: json['lessonId'] ?? '',
      kind: json['kind'] ?? '',
      mimeType: json['mimeType'] ?? '',
      url: json['url'] ?? '',
      hlsUrl: json['hlsUrl'],
      durationSeconds: json['durationSeconds'] ?? 0,
      resumeAtSeconds: json['resumeAtSeconds'] ?? 0,
      urlExpiresAt: json['urlExpiresAt'],
    );
  }
}
