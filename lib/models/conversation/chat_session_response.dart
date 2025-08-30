class ChatSessionResponse {
  String? chatId;
  String? chatName;
  String? createdAt;

  ChatSessionResponse({this.chatId, this.chatName, this.createdAt});

  ChatSessionResponse.fromJson(Map<String, dynamic> json) {
    chatId = json['chatId'];
    chatName = json['chatName'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['chatId'] = this.chatId;
    data['chatName'] = this.chatName;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
