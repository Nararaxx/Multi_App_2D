class CourseModel {
  final int id;
  final String title;
  final String body;

  CourseModel({required this.id, required this.title, required this.body});

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}