class EducationModel {
  final String eduId;
  final String eduTitle;
  final String eduDescription;
  final String? docId;

  EducationModel({
    required this.eduId,
    required this.eduTitle,
    required this.eduDescription,
    this.docId,
  });

  factory EducationModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    return EducationModel(
      eduId: json['eduId'],
      eduTitle: json['eduTitle'],
      eduDescription: json['eduDescription'],
      docId: docId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'eduId': eduId,
      'eduTitle': eduTitle,
      'eduDescription': eduDescription,
    };
  }
}
