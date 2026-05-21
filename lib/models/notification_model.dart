class NotificationModel {
  final int? version;
  final String? createdAt;
  final String? updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final int id;
  final String? title;
  final String? content;
  final String? image;
  final String? notificationType;
  final String? userId;
  final String? sendNotificationId;
  final bool read;

  NotificationModel({
    this.version,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
    required this.id,
    this.title,
    this.content,
    this.image,
    this.notificationType,
    this.userId,
    this.sendNotificationId,
    this.read = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      version: json['version'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      createdBy: json['createdBy'],
      updatedBy: json['updatedBy'],
      id: json['id'] ?? 0,
      title: json['title'],
      content: json['content'],
      image: json['image'],
      notificationType: json['notificationType'],
      userId: json['userId'],
      sendNotificationId: json['sendNotificationId'],
      read: json['read'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'id': id,
      'title': title,
      'content': content,
      'image': image,
      'notificationType': notificationType,
      'userId': userId,
      'sendNotificationId': sendNotificationId,
      'read': read,
    };
  }

  NotificationModel copyWith({bool? read}) {
    return NotificationModel(
      version: version,
      createdAt: createdAt,
      updatedAt: updatedAt,
      createdBy: createdBy,
      updatedBy: updatedBy,
      id: id,
      title: title,
      content: content,
      image: image,
      notificationType: notificationType,
      userId: userId,
      sendNotificationId: sendNotificationId,
      read: read ?? this.read,
    );
  }
}