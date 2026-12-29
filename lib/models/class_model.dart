class ClassModel {
  final int id;
  final String name;

  const ClassModel({
    required this.id,
    required this.name,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: (json['PR_ID'] as num?)?.toInt() ?? 0,
      name: (json['PR_NAME'] ?? '').toString(),
    );
  }
}