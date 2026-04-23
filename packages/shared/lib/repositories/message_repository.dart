/// BigUp V3 — Message Repository Interface
/// Defines the contract for messaging operations.
/// TODO(backend): Implement ApiMessageRepository hitting /api/v3/messages
library;

import '../models/message.dart';

abstract class MessageRepository {
  /// Get all conversations for the current user.
  Future<List<Conversation>> getConversations(String userId);

  /// Get messages in a specific conversation.
  Future<List<Message>> getMessages(String conversationId);

  /// Send a message in a conversation (mock — just adds to local list).
  /// TODO(backend): POST /api/v3/messages/{conversationId}
  Future<Message> sendMessage(String conversationId, String text);
}
