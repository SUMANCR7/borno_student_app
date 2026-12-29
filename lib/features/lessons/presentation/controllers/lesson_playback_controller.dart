// Lesson Playback Controller


import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../data/lesson_repository.dart';

class LessonPlaybackController extends GetxController {
  final LessonRepository _repository;
  final String lessonId;

  LessonPlaybackController(this._repository, this.lessonId);

  VideoPlayerController? videoController;

  final isLoading = true.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    initializeVideo();
  }

  Future<void> initializeVideo() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Get playback URL from backend.
      final playback = await _repository.getLessonPlayback(lessonId);

      print('VIDEO KIND: ${playback.kind}');
      print('VIDEO MIME TYPE: ${playback.mimeType}');
      print('VIDEO DURATION: ${playback.durationSeconds}');
      print('RESUME POSITION: ${playback.resumeAtSeconds}');
      print('HLS AVAILABLE: ${playback.hlsUrl != null && playback.hlsUrl!.isNotEmpty}');

      // Use HLS URL when available, otherwise use normal URL.
      final videoUrl = playback.url;

      if (videoUrl.isEmpty) {
        throw Exception('Video URL is not available.');
      }

      videoController = VideoPlayerController.networkUrl(
        Uri.parse(videoUrl),
      );

      await videoController!.initialize();



      // Resume from the previous watching position.
      if (playback.resumeAtSeconds > 0) {
        await videoController!.seekTo(
          Duration(seconds: playback.resumeAtSeconds),
        );
      }

      isLoading.value = false;
    } catch (e) {
      errorMessage.value =
          e.toString().replaceFirst('Exception: ', '');
      isLoading.value = false;
    }
  }

  Future<void> togglePlayPause() async {
    if (videoController == null) return;

    if (videoController!.value.isPlaying) {
      await videoController!.pause();
    } else {
      await videoController!.play();
    }
  }

  @override
  void onClose() {
    videoController?.dispose();
    super.onClose();
  }
}
