class VotingAllModel {
  int? id;
  String? title;
  String? createdAt;
  String? type;
  String? role;

  VotingAllModel({this.id, this.title, this.createdAt, this.type, this.role});

  VotingAllModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    createdAt = json['createdAt'];
    type = json['type'];
    role = json['role'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['title'] = this.title;
    data['createdAt'] = this.createdAt;
    data['type'] = this.type;
    data['role'] = this.role;
    return data;
  }
}
