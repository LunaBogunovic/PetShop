class ProductModel {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final String categorySlug;
  final List<String> petTypes; // pas, macka, riba...
  final List<String> images;
  final String? badge;
  final int stock;

  const ProductModel({
    required this.id,
    required this.name,
    this.subtitle = '',
    required this.price,
    required this.categorySlug,
    this.petTypes = const [],
    this.images = const [],
    this.badge,
    this.stock = 0,
  });

  String get imageUrl => images.isNotEmpty ? images.first : '';

  // 1850 -> "1.850 RSD"
  String get priceText {
    final s = price.round().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '$buf RSD';
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final cat = json['category'];
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      subtitle: json['subtitle'] ?? '',
      price: (json['price'] as num).toDouble(),
      categorySlug: cat is Map ? (cat['slug'] ?? '') : '',
      petTypes: List<String>.from(json['petTypes'] ?? []),
      images: List<String>.from(json['images'] ?? []),
      badge: json['badge'],
      stock: (json['stock'] as num?)?.toInt() ?? 0,
    );
  }
}