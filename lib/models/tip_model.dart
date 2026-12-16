class TipModel {
  final String id;
  final String title;
  final String summary;
  final String content;
  final String petType;

  const TipModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    required this.petType,
  });

  factory TipModel.fromJson(Map<String, dynamic> json) {
    return TipModel(
      id: (json['_id'] ?? json['id']).toString(),
      title: json['title'] as String,
      summary: json['summary'] as String,
      content: json['content'] as String,
      petType: (json['petType'] ?? 'sve') as String,
    );
  }
}