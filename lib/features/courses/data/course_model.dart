// Create Course Model



class CourseModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String level;
  final String thumbnailUrl;
  final String instructorName;
  final int lessonCount;
  final int studentCount;
  final bool isEnrolled;
  final double price;
  final double ratingAverage;
  final int ratingCount;

  const CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.thumbnailUrl,
    required this.instructorName,
    required this.lessonCount,
    required this.studentCount,
    required this.isEnrolled,
    required this.price,
    required this.ratingAverage,
    required this.ratingCount,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic value) {
      if (value is num) return value.toDouble();
      return double.tryParse(value?.toString() ?? '') ?? 0.0;
    }

    int toInt(dynamic value) {
      if (value is num) return value.toInt();
      return int.tryParse(value?.toString() ?? '') ?? 0;
    }

    // print('COURSE TITLE: ${json['title']}');
    // print('COURSE PRICE: ${json['price']}');
    // print('THUMBNAIL URL: ${json['thumbnailUrl']}');
    // print('IS ENROLLED: ${json['isEnrolled']}');

    return CourseModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      level: json['level']?.toString() ?? '',
      thumbnailUrl: json['thumbnailUrl']?.toString().trim() ?? '',
      instructorName: json['instructorName']?.toString() ?? '',
      lessonCount: toInt(json['lessonCount']),
      studentCount: toInt(json['studentCount']),
      isEnrolled: json['isEnrolled'] == true,
      price: toDouble(json['price']),
      ratingAverage: toDouble(json['ratingAverage']),
      ratingCount: toInt(json['ratingCount']),
    );
  }
}

