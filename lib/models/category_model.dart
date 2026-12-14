class CategoryModel {
  final int id;
  final String name;

  const CategoryModel({
    required this.id,
    required this.name,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['PR_ID'] as num?)?.toInt() ?? 0,
      name: (json['PR_NAME'] ?? '').toString().trim(),
    );
  }
}