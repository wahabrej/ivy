class FeedStoryModel {
  String? id;
  String? title;
  String? thumbnailUrl;
  int? newContentCount;

  FeedStoryModel({
    this.id,
    this.title,
    this.thumbnailUrl,
    this.newContentCount,
  });

  FeedStoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString(); // Ensure string type
    title = json['title']?.toString();
    thumbnailUrl = json['thumbnailUrl']?.toString();
    newContentCount = json['newContentCount'] is int
        ? json['newContentCount']
        : int.tryParse(json['newContentCount'].toString());
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'newContentCount': newContentCount,
    };
  }
}