import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

final chatViewModelProvider = StateNotifierProvider<ChatViewModel, ChatState>((ref) {
  return ChatViewModel();
});

class ChatViewModel extends StateNotifier<ChatState> {
  ChatViewModel() : super(ChatState.initial());

  void sendMessage(String content, String receiverId) {
    final newMessage = MessageModel.mock('current_user', receiverId, content);
    final updatedChats = state.chats.map((chat) {
      if (chat.user.id == receiverId) {
        return ChatModel(
          user: chat.user,
          messages: [...chat.messages, newMessage],
          unreadCount: chat.unreadCount,
          lastMessageTime: newMessage.timestamp,
        );
      }
      return chat;
    }).toList();

    state = state.copyWith(chats: updatedChats);
  }

  void markAsRead(String userId) {
    final updatedChats = state.chats.map((chat) {
      if (chat.user.id == userId) {
        return ChatModel(
          user: chat.user,
          messages: chat.messages.map((m) {
            if (!m.isRead && m.receiverId != chat.user.id) {
              return MessageModel(
                id: m.id,
                senderId: m.senderId,
                receiverId: m.receiverId,
                content: m.content,
                timestamp: m.timestamp,
                isRead: true,
                type: m.type,
              );
            }
            return m;
          }).toList(),
          unreadCount: 0,
          lastMessageTime: chat.lastMessageTime,
        );
      }
      return chat;
    }).toList();

    state = state.copyWith(chats: updatedChats);
  }
}

class ChatState {
  final List<ChatModel> chats;
  final bool isLoading;

  ChatState({
    required this.chats,
    required this.isLoading,
  });

  factory ChatState.initial() {
    final mockUsers = List.generate(5, (index) => UserModel.mock(index));
    final mockChats = mockUsers.map((user) {
      final mockMessages = List.generate(3, (index) {
        return MessageModel.mock(
          index % 2 == 0 ? 'current_user' : user.id,
          index % 2 == 0 ? user.id : 'current_user',
          'This is message ${index + 1}',
        );
      });
      return ChatModel.mock(user, mockMessages);
    }).toList();

    return ChatState(
      chats: mockChats,
      isLoading: false,
    );
  }

  ChatState copyWith({
    List<ChatModel>? chats,
    bool? isLoading,
  }) {
    return ChatState(
      chats: chats ?? this.chats,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}