class CareerModel {
  final int careerId;
  final String jobTitle;
  final String description;
  final String location;
  final String qualification;
  final String experience;
  final String payRange;
  final int status;
  final String createdAt;
  final String modifiedAt;

  const CareerModel({
    required this.careerId,
    required this.jobTitle,
    required this.description,
    required this.location,
    required this.qualification,
    required this.experience,
    required this.payRange,
    required this.status,
    required this.createdAt,
    required this.modifiedAt,
  });

  factory CareerModel.fromJson(Map<String, dynamic> json) {
    return CareerModel(
      careerId: (json['PR_CAREER_ID'] as num?)?.toInt() ?? 0,
      jobTitle: (json['PR_JOB_TITLE'] ?? '').toString().trim(),
      description: (json['PR_DESCRIPTION'] ?? '').toString().trim(),
      location: (json['PR_LOCATION'] ?? '').toString().trim(),
      qualification: (json['PR_QUALIFICATION'] ?? '').toString().trim(),
      experience: (json['PR_EXPERIANCE'] ?? '').toString().trim(),
      payRange: (json['PR_PAYRANGE'] ?? '').toString().trim(),
      status: (json['PR_STATUS'] as num?)?.toInt() ?? 0,
      createdAt: (json['PR_CREATED_AT'] ?? '').toString(),
      modifiedAt: (json['PR_MODIFIED_AT'] ?? '').toString(),
    );
  }
}