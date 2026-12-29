// Lesson Controller

import 'package:get/get.dart';

import '../../data/lesson_model.dart';
import '../../data/lesson_repository.dart';

class LessonController extends GetxController {
  final LessonRepository _repository;
  final String courseId;

  LessonController(this._repository, this.courseId);

  final RxList<LessonModel> lessons = <LessonModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLessons();
  }

  Future<void> fetchLessons() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getLessons(courseId);

      lessons.assignAll(result);
    } catch (e) {
      errorMessage.value =
          e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
}