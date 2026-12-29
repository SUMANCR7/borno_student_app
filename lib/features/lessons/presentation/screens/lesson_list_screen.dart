// Lesson Screen

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/lesson_repository.dart';
import '../controllers/lesson_controller.dart';
import '../controllers/lesson_playback_controller.dart';
import 'lesson_video_screen.dart';

class LessonListScreen extends GetView<LessonController> {
  const LessonListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Lessons')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 45, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.fetchLessons,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }

        if (controller.lessons.isEmpty) {
          return const Center(child: Text('No lessons available yet.'));
        }

        return RefreshIndicator(
          onRefresh: controller.fetchLessons,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: controller.lessons.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final lesson = controller.lessons[index];

              return Card(
                child: ListTile(
                  leading: Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.play_circle_outline,
                      color: Colors.blue,
                      size: 32,
                    ),
                  ),
                  title: Text(lesson.title),
                  subtitle: Text(
                    '${lesson.type.toUpperCase()} • '
                        '${(lesson.durationSeconds / 60).ceil()} min',
                  ),
                  trailing: Icon(
                    lesson.isLocked
                        ? Icons.lock_outline
                        : Icons.play_arrow,
                  ),
                  onTap: () {
                    if (lesson.isLocked) {
                      Get.snackbar(
                        'Lesson Locked',
                        'You are not enrolled in this course.',
                      );
                      return;
                    }

                    Get.to(
                          () => const LessonVideoScreen(),
                      binding: BindingsBuilder(() {
                        Get.put<LessonPlaybackController>(
                          LessonPlaybackController(
                            Get.find<LessonRepository>(),
                            lesson.id,
                          ),
                        );
                      }),
                    );
                  },
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
