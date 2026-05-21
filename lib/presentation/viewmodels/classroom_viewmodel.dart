import 'package:flutter/material.dart';
import 'package:students_interaction_app/data/models/chat_message_model.dart';
import 'package:students_interaction_app/domain/repositories/chat_repository.dart';

class ClassroomViewModel extends ChangeNotifier {
  final ChatRepository _chatRepository;

  List<ChatMessageModel> _chatMessages = [];
  bool _isMicOn = true;
  bool _isVideoOn = true;
  bool _isHandRaised = false;
  bool _isLoading = false;

  ClassroomViewModel({required ChatRepository chatRepository})
      : _chatRepository = chatRepository {
    loadChat();
  }

  List<ChatMessageModel> get chatMessages => _chatMessages;
  bool get isMicOn => _isMicOn;
  bool get isVideoOn => _isVideoOn;
  bool get isHandRaised => _isHandRaised;
  bool get isLoading => _isLoading;

  Future<void> loadChat() async {
    _isLoading = true;
    notifyListeners();

    try {
      _chatMessages = await _chatRepository.getChatMessages();
    } catch (e) {
      debugPrint('Error loading chat messages: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleMic() {
    _isMicOn = !_isMicOn;
    notifyListeners();
  }

  void toggleVideo() {
    _isVideoOn = !_isVideoOn;
    notifyListeners();
  }

  void toggleHandRaised() {
    _isHandRaised = !_isHandRaised;
    notifyListeners();
  }

  Future<void> sendChatMessage(String text) async {
    if (text.trim().isEmpty) return;

    try {
      // For mock purposes, sender is "Hailee Steinfeld" (the logged-in student)
      final newMsg = await _chatRepository.sendMessage(text, 'Hailee Steinfeld');
      _chatMessages.add(newMsg);
      notifyListeners();
    } catch (e) {
      debugPrint('Error sending message: $e');
    }
  }
}
