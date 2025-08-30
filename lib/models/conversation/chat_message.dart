class ChatMessage {
  final String text;
  final bool isUser; // true for user, false for system
  final String time;

  ChatMessage({required this.text, required this.isUser, required this.time});
}