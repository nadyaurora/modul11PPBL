import '../utils/helpers.dart';
class Post {
  final int id;
  final int? userId;
  final String title;
  final String content;
  final String? fileName; 
  final String? fileUrl; 
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    this.fileName,
    this.fileUrl,
    this.createdAt,
    this.updatedAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: int.parse(json['id'].toString()),
      userId: int.tryParse(json['user_id'].toString()),
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      fileName: json['file_name'],
      fileUrl: json['file_url'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '')?.toLocal(),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? '')?.toLocal(),
    );
  }

  bool get hasFile => fileUrl != null;

  bool get hasImage => hasFile && isImageFile(fileName ?? '');

  String get imageUrl => '$fileUrl?v=${updatedAt?.millisecondsSinceEpoch}';
}
