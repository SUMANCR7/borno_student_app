// Create Course Details Screen

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../lessons/data/lesson_repository.dart';
import '../../../lessons/presentation/controllers/lesson_controller.dart';
import '../../../lessons/presentation/screens/lesson_list_screen.dart';
import '../controllers/course_details_controller.dart';

//import '../../../../lessons/data/lesson_repository.dart';
//import '../../../../lessons/presentation/controllers/lesson_controller.dart';
//import '../../../../lessons/presentation/screens/lesson_list_screen.dart';

class CourseDetailsScreen extends GetView<CourseDetailsController> {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Details')),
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
                    onPressed: controller.fetchCourseDetails,
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            ),
          );
        }

        final course = controller.course.value;

        if (course == null) {
          return const Center(child: Text('Course not found.'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 190,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.play_circle_outline,
                  size: 65,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                course.category,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                course.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                course.description,
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),

              const SizedBox(height: 20),

              _buildInfoRow(
                Icons.person_outline,
                'Instructor',
                course.instructorName,
              ),

              _buildInfoRow(
                Icons.menu_book_outlined,
                'Lessons',
                '${course.lessonCount}',
              ),

              _buildInfoRow(
                Icons.people_outline,
                'Students',
                '${course.studentCount}',
              ),

              _buildInfoRow(
                Icons.star_outline,
                'Rating',
                '${course.ratingAverage} (${course.ratingCount} reviews)',
              ),

              _buildInfoRow(Icons.signal_cellular_alt, 'Level', course.level),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    course.price <= 0
                        ? 'Free'
                        : '৳${course.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  if (course.isEnrolled)
                    const Chip(
                      label: Text('Enrolled'),
                      avatar: Icon(Icons.check_circle, color: Colors.green),
                    ),
                ],
              ),
              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.to(
                      () => const LessonListScreen(),
                      binding: BindingsBuilder(() {
                        Get.put<LessonController>(
                          LessonController(
                            Get.find<LessonRepository>(),
                            course.id,
                          ),
                        );
                      }),
                    );
                  },
                  icon: const Icon(Icons.menu_book),
                  label: const Text('View Lessons'),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
