class ServiceModel {
  final int id;
  final String title;
  final String value;
  final String? imagePath;
  final String? icon;

  const ServiceModel({
    required this.id,
    required this.title,
    required this.value,
    this.imagePath,
    this.icon,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      value: json['value'] as String? ?? '',
      imagePath: json['imagePath'] as String?,
      icon: json['icon'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'value': value,
      if (imagePath != null) 'imagePath': imagePath,
      if (icon != null) 'icon': icon,
    };
  }
}
