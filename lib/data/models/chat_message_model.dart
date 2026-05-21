class ChatMessageModel {
  final String id;
  final String senderName;
  final String messageText;
  final String timestamp;

  ChatMessageModel({
    required this.id,
    required this.senderName,
    required this.messageText,
    required this.timestamp,
  });
}
