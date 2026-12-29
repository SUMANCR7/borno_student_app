// Create Home Screen


import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/storage/token_storage.dart';
import '../../data/course_model.dart';
import '../controllers/course_controller.dart';

import '../controllers/course_details_controller.dart';
import 'course_details_screen.dart';

import '../../data/course_repository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CourseController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Borno Student',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.fetchCourses,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hello, Student 👋',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Continue your learning journey.',
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 24),

                      // Search Field
                      TextField(
                        onChanged: controller.searchCourses,
                        decoration: InputDecoration(
                          hintText: 'Search courses...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              controller.searchCourses('');
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      const Text(
                        'Explore Courses',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // Course List
              Obx(() {
                if (controller.isLoading.value &&
                    controller.courses.isEmpty) {
                  return const SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                if (controller.errorMessage.value.isNotEmpty &&
                    controller.courses.isEmpty) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                              onPressed: controller.fetchCourses,
                              child: const Text('Try Again'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                if (controller.courses.isEmpty) {
                  return const SliverFillRemaining(
                    child: Center(
                      child: Text('No courses available right now.'),
                    ),
                  );
                }

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final course = controller.courses[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: CourseCard(course: course),
                        );
                      },
                      childCount: controller.courses.length,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// Course Card
class CourseCard extends StatelessWidget {
  final CourseModel course;

  const CourseCard({
    super.key,
    required this.course,
  });

  // Thumbnail

  Widget _buildThumbnail() {
    return FutureBuilder<String?>(
      future: Get.find<TokenStorage>().getAccessToken(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _thumbnailPlaceholder();
        }

        final token = snapshot.data;

        if (course.thumbnailUrl.isEmpty) {
          return _thumbnailPlaceholder();
        }

        debugPrint('IMAGE URL: ${course.thumbnailUrl}');
        debugPrint('IMAGE TOKEN: ${token == null ? "NULL" : "AVAILABLE"}');

        return CachedNetworkImage(
          imageUrl: course.thumbnailUrl,
          httpHeaders: token != null
              ? {'Authorization': 'Bearer $token'}
              : {},
          height: 170,
          width: double.infinity,
          fit: BoxFit.cover,

          placeholder: (context, url) {
            debugPrint('IMAGE LOADING: $url');
            return _thumbnailPlaceholder();
          },

          imageBuilder: (context, imageProvider) {
            debugPrint('THUMBNAIL IMAGE BUILT: ${course.title}');
            return Image(
              image: imageProvider,
              fit: BoxFit.contain,
              width: double.infinity,
              height: 130,
              errorBuilder: (context, error, stackTrace) {
                debugPrint('IMAGE RENDER ERROR: $error');

                return const Center(
                  child: Text('RENDER FAILED'),
                );
              },
            );
          },

          errorWidget: (context, url, error) {
            debugPrint('THUMBNAIL ERROR: $error');
            return _thumbnailPlaceholder();
          },

        );
      },
    );
  }


  // Thumbnail Placeholder
  Widget _thumbnailPlaceholder() {
    return Container(
      height: 170,
      width: double.infinity,
      color: Colors.blue.shade50,
      child: const Center(
        child: Icon(
          Icons.menu_book_rounded,
          size: 50,
          color: Colors.blue,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
        clipBehavior: Clip.antiAlias,
        elevation: 1,
        child: InkWell(
          onTap: () {
            Get.to(
                  () => const CourseDetailsScreen(),
              binding: BindingsBuilder(() {
                Get.put<CourseDetailsController>(
                  CourseDetailsController(
                    Get.find<CourseRepository>(),
                    course.id,
                  ),
                );
              }),
            );
          },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildThumbnail(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  course.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),

                // Instructor and Rating
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 17,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        course.instructorName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 17,
                    ),
                    Text(
                      course.ratingAverage.toStringAsFixed(1),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Lessons and Price

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${course.lessonCount} lessons'),

                    Row(
                      children: [
                        Text(
                          course.price <= 0
                              ? 'Free'
                              : '৳${course.price.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),

                        if (course.isEnrolled) ...[
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 16,
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            'Enrolled',
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),

              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
