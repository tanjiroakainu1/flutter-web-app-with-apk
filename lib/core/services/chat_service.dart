import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/chat_message.dart';

/// Chat for admin and superadmin. Persisted in local storage.
class ChatService {
  ChatService._();
  static final ChatService instance = ChatService._();

  static const String _keyMessages = 'food_ordering_hermana_chat_messages';
  static const String _keyIdCounter = 'food_ordering_hermana_chat_id_counter';

  final List<ChatMessage> _messages = [];
  int _idCounter = 1;

  List<ChatMessage> get messages => List.unmodifiable(_messages);

  /// Load messages from local storage. Call from main() before runApp.
  Future<void> loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyMessages);
    if (jsonStr != null) {
      try {
        final list = jsonDecode(jsonStr) as List<dynamic>;
        _messages.clear();
        for (final e in list) {
          _messages.add(ChatMessage.fromJson(Map<String, dynamic>.from(e as Map)));
        }
      } catch (_) {}
    }
    _idCounter = prefs.getInt(_keyIdCounter) ?? 1;
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyMessages, jsonEncode(_messages.map((e) => e.toJson()).toList()));
    await prefs.setInt(_keyIdCounter, _idCounter);
  }

  void addMessage(String senderRole, String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    _messages.add(ChatMessage(
      id: 'msg-$_idCounter',
      senderRole: senderRole,
      text: t,
      createdAt: DateTime.now(),
    ));
    _idCounter++;
    _saveToStorage();
  }
}
