/// Chat message for admin/superadmin chat only. Persisted in local storage.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderRole,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String senderRole;
  final String text;
  final DateTime createdAt;

  String get senderLabel => senderRole == 'superadmin' ? 'Superadmin' : 'Admin';

  Map<String, dynamic> toJson() => {
        'id': id,
        'senderRole': senderRole,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
      };

  static ChatMessage fromJson(Map<String, dynamic> json) => ChatMessage(
        id: json['id'] as String,
        senderRole: json['senderRole'] as String,
        text: json['text'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
