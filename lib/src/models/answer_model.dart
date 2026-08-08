class AnswerModel {
  final String id;
  final String optionText;
  final bool isCorrect;

  AnswerModel({
    required this.id,
    required this.optionText,
    this.isCorrect = false,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    return AnswerModel(
      id: json['id'] ?? '',
      optionText: json['option_text'] ?? '',
      isCorrect: json['is_correct'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'option_text': optionText,
      'is_correct': isCorrect,
    };
  }
}
