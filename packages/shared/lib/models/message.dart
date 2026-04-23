/// BigUp V3 — Message / Conversation Model
/// Used in: Messages List, Message Thread screens.
library;

class Conversation {
  final String id;
  final String participantName;
  final String? participantPhotoUrl;
  final String lastMessage;
  final DateTime lastMessageTime;
  final bool isUnread;
  final int unreadCount;

  const Conversation({
    required this.id,
    required this.participantName,
    this.participantPhotoUrl,
    required this.lastMessage,
    required this.lastMessageTime,
    this.isUnread = false,
    this.unreadCount = 0,
  });
}

class Message {
  final String id;
  final String conversationId;
  final String senderId;
  final String text;
  final DateTime sentAt;
  final bool isMe; // Whether the current user sent this message

  const Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.text,
    required this.sentAt,
    required this.isMe,
  });
}
