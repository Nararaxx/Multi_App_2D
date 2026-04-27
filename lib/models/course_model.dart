class CourseModel {
  final int id;
  final String title;
  final String body;

  // hardcoded data
  final String teacherName;
  final String categoryName;
  final int totalVideos;

  CourseModel({
    required this.id,
    required this.title,
    required this.body,
    this.teacherName = "Sato Hiroshi",
    this.categoryName = "Foundational Japanese",
    this.totalVideos = 45,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      teacherName: json['teacher_name'] ?? "Tanaka Yuki",
      categoryName: json['category_name'] ?? "Japanese Language",
      totalVideos: json['video_count'] ?? 50,
    );
  }
}