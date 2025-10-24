import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// ignore: unused_import
import '/core/models.dart';
import '/core/api_client.dart';
import '/features/chat/chat_repository.dart';
import '/features/chat/chat_controller.dart';
import '/features/chat/chat_screen.dart';

void main() {
  const baseUrl = 'http://10.0.2.2:8000'; //URL
  final api = ApiClient(baseUrl);
  final repo = ChatRepository(api);
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final ChatRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatController(repo),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ChatScreen(),
      ),
    );
  }
}
