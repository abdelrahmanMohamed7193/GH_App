class CategoryModel {
  final int id;
  final String title;
  final String? imagePath;
  final String? icon;

  const CategoryModel({
    required this.id,
    required this.title,
    this.imagePath,
    this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      imagePath: json['imagePath'] as String?,
      icon: json['icon'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      if (imagePath != null) 'imagePath': imagePath,
      if (icon != null) 'icon': icon,
    };
  }
}
