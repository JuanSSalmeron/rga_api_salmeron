import '/core/api_client.dart';
import '/core/models.dart';

class ChatRepository {
  final ApiClient api;

  ChatRepository(this.api);

  Future<String> ask(String message, List<Message> history) async {
    final response = await api.post('/chat', {
      "message": message,
      "history": history.map((m) => m.toJson()).toList(),
    });
    return response.data['answer'] ?? "Sin respuesta.";
  }
}
