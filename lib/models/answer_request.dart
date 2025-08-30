// models/answer_request.dart

class AnswerRequest {
  List<Answer> answers;

  AnswerRequest({
    required this.answers,
  });

  factory AnswerRequest.fromJson(Map<String, dynamic> json) {
    var answersList = json['answers'] as List;
    List<Answer> answers = answersList.map((i) => Answer.fromJson(i)).toList();
    return AnswerRequest(answers: answers);
  }

  Map<String, dynamic> toJson() {
    return {
      'answers': answers.map((answer) => answer.toJson()).toList(),
    };
  }
}

class Answer {
  String questionId;
  String selectedOptionKey;

  Answer({
    required this.questionId,
    required this.selectedOptionKey,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      questionId: json['questionId'],
      selectedOptionKey: json['selectedOptionKey'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'questionId': questionId,
      'selectedOptionKey': selectedOptionKey,
    };
  }
}