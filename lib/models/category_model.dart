class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final String iconName; // naziv Material ikonice, npr. "pets"
  final List<CategoryModel> children;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    this.iconName = 'category',
    this.children = const [],
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      iconName: json['icon'] ?? 'category',
      children: ((json['children'] as List?) ?? [])
          .map((c) => CategoryModel.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}