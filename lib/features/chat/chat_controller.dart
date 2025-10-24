import 'package:flutter/foundation.dart';
import '/core/models.dart';
import '/features/chat/chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository repo;
  bool loading = false;
  List<Message> messages = [];

  ChatController(this.repo);

  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;
    messages.add(Message(role: 'user', content: text));
    loading = true;
    notifyListeners();

    try {
      final answer = await repo.ask(text, messages);
      messages.add(Message(role: 'assistant', content: answer));
    } catch (e) {
      messages.add(Message(role: 'assistant', content: 'Error de conexión.'));
    }

    loading = false;
    notifyListeners();
  }
}
