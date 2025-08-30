class PreferencesResponse {
  String? id;
  String? question;
  int? currentStep;
  int? optionsToSelect;
  List<Options>? options;

  PreferencesResponse({
    this.id,
    this.question,
    this.currentStep,
    this.optionsToSelect,
    this.options,
  });

  // Updated to handle Map properly
  factory PreferencesResponse.fromJson(Map<String, dynamic> json) {
    return PreferencesResponse(
      id: json['id'],
      question: json['question'],
      currentStep: json['currentStep'],
      optionsToSelect: json['optionsToSelect'],
      options: json['options'] != null
          ? List<Options>.from(json['options'].map((v) => Options.fromJson(v)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['question'] = this.question;
    data['currentStep'] = this.currentStep;
    data['optionsToSelect'] = this.optionsToSelect;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  String? id;
  String? label;
  String? imageUrl;

  Options({this.id, this.label, this.imageUrl});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    label = json['label'];
    imageUrl = json['imageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['label'] = this.label;
    data['imageUrl'] = this.imageUrl;
    return data;
  }
}