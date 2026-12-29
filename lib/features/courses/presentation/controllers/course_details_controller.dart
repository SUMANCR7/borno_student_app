// Create Course Details Controller


import 'package:get/get.dart';

import '../../data/course_model.dart';
import '../../data/course_repository.dart';

class CourseDetailsController extends GetxController {
  final CourseRepository _repository;
  final String courseId;

  CourseDetailsController(this._repository, this.courseId);

  final Rxn<CourseModel> course = Rxn<CourseModel>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCourseDetails();
  }

  Future<void> fetchCourseDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _repository.getCourseDetails(courseId);

      course.value = result;
    } catch (e) {
      errorMessage.value =
          e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading.value = false;
    }
  }
}
