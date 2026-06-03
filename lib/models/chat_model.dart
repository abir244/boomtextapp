import 'user_model.dart';
import 'message_model.dart';

class ChatModel {
  final UserModel user;
  final List<MessageModel> messages;
  final int unreadCount;
  final DateTime lastMessageTime;

  ChatModel({
    required this.user,
    required this.messages,
    required this.unreadCount,
    required this.lastMessageTime,
  });

  factory ChatModel.mock(UserModel user, List<MessageModel> messages) {
    return ChatModel(
      user: user,
      messages: messages,
      unreadCount: messages.where((m) => !m.isRead && m.receiverId != user.id).length,
      lastMessageTime: messages.isNotEmpty ? messages.last.timestamp : DateTime.now(),
    );
  }
}