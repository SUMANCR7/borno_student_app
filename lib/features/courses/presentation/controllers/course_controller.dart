// Create Course Controller


import 'dart:async';

import 'package:get/get.dart';

import '../../data/course_model.dart';
import '../../data/course_repository.dart';

class CourseController extends GetxController {
  final CourseRepository _repository;

  CourseController(this._repository);

  final RxList<CourseModel> courses = <CourseModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  Timer? _searchTimer;

  @override
  void onInit() {
    super.onInit();
    fetchCourses();
  }

  void searchCourses(String query) {
    _searchTimer?.cancel();

    _searchTimer = Timer(
      const Duration(milliseconds: 500),
          () {
        fetchCourses(search: query.trim());
      },
    );
  }

  Future<void> fetchCourses({
    String? search,
    String? category,
    String? level,
    String sort = 'newest',
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getCourses(
        search: search,
        category: category,
        level: level,
        sort: sort,
      );

      courses.assignAll(result);
    } catch (e) {
      errorMessage.value =
          e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _searchTimer?.cancel();
    super.onClose();
  }
}


