import 'package:flutter/material.dart';
import '/models/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color coffeeDark = const Color(0xFF3E2723);
    final Color coffeeMedium = const Color(0xFF6D4C41);
    final Color coffeeLight = const Color(0xFFD7CCC8);
    final Color coffeeCream = const Color(0xFFF5F5F5);

    return Align(
      alignment: message.isUserMessage
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: message.isUserMessage
              ? Colors.blue[300] // User: Brighter blue
              : Colors.green[100], // AI: Green (Gemini!)
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(message.isUserMessage ? 16 : 0),
            bottomRight: Radius.circular(message.isUserMessage ? 0 : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 18,
            color: message.isUserMessage ? Colors.white : coffeeDark,
          ),
        ),
      ),
    );
  }
}