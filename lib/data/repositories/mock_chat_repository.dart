import 'package:students_interaction_app/data/models/chat_message_model.dart';
import 'package:students_interaction_app/domain/repositories/chat_repository.dart';

class MockChatRepository implements ChatRepository {
  final List<ChatMessageModel> _messages = [
    ChatMessageModel(
      id: 'msg_1',
      senderName: 'Esther Howard',
      messageText: "Haha that's terrifying",
      timestamp: '12:30 PM',
    ),
  ];

  @override
  Future<List<ChatMessageModel>> getChatMessages() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return List.from(_messages);
  }

  @override
  Future<ChatMessageModel> sendMessage(String messageText, String senderName) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final newMsg = ChatMessageModel(
      id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
      senderName: senderName,
      messageText: messageText,
      timestamp: '12:31 PM', // Simplifying mock timestamp
    );
    _messages.add(newMsg);
    return newMsg;
  }
}
