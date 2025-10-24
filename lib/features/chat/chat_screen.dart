import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chatbot_rag_fastapi/features/chat/chat_controller.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Chatbot RAG',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[600],
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Fondo con imagen saludable
          Positioned.fill(
            child: Opacity(
              opacity: 0.25,
              child: Image.asset(
                'assets/images/bg_healthy.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Contenido principal
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: chat.messages.length,
                    itemBuilder: (context, index) {
                      final msg = chat.messages[index];
                      return MessageBubble(
                        role: msg.role,
                        content: msg.content,
                      );
                    },
                  ),
                ),
                if (chat.loading) const TypingIndicator(),
                const Divider(height: 1),
                InputBar(
                  onSend: (text) => chat.send(text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
