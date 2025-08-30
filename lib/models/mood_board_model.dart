class MoodBoardModel {
  int? id;
  String? name;
  String? imageUrl;

  MoodBoardModel({this.id, this.name, this.imageUrl});

  factory MoodBoardModel.fromJson(Map<String, dynamic> json) {
    return MoodBoardModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
    };
  }
}
