// Video Player Screen


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../controllers/lesson_playback_controller.dart';

class LessonVideoScreen extends GetView<LessonPlaybackController> {
  const LessonVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson Video'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 48,
                  color: Colors.red,
                ),
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage.value,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.initializeVideo,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final video = controller.videoController;

        if (video == null || !video.value.isInitialized) {
          return const Center(
            child: Text('Video is not available.'),
          );
        }

        return Center(
          child: AspectRatio(
            aspectRatio: video.value.aspectRatio,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(video),

                GestureDetector(
                  onTap: controller.togglePlayPause,
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: ValueListenableBuilder(
                        valueListenable: video,
                        builder: (context, value, child) {
                          return Icon(
                            value.isPlaying
                                ? Icons.pause_circle
                                : Icons.play_circle,
                            color: Colors.white,
                            size: 64,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
