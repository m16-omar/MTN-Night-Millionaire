import 'answer_model.dart';

class QuestionModel {
  final String id;
  final String text;
  final int timeLimitSeconds;
  final List<AnswerModel> answers;

  QuestionModel({
    required this.id,
    required this.text,
    required this.timeLimitSeconds,
    required this.answers,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? '',
      text: json['text'] ?? '',
      timeLimitSeconds: json['time_limit_seconds'] ?? 10,
      answers: (json['answers'] as List<dynamic>?)
              ?.map((e) => AnswerModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'time_limit_seconds': timeLimitSeconds,
      'answers': answers.map((e) => e.toJson()).toList(),
    };
  }
}
