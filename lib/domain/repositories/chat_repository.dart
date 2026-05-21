import 'package:students_interaction_app/data/models/chat_message_model.dart';

abstract class ChatRepository {
  Future<List<ChatMessageModel>> getChatMessages();
  Future<ChatMessageModel> sendMessage(String messageText, String senderName);
}
