// Root model
class AppDataModel {
  final String currentUserId;
  final List<User> users;
  final List<Chat> chats;

  AppDataModel({
    required this.currentUserId,
    required this.users,
    required this.chats,
  });

  factory AppDataModel.fromJson(Map<String, dynamic> json) {
    return AppDataModel(
      currentUserId: json['current_user_id'],
      users: (json['users'] as List).map((e) => User.fromJson(e)).toList(),
      chats: (json['chats'] as List).map((e) => Chat.fromJson(e)).toList(),
    );
  }
}

// User model
class User {
  final String userId;
  final String name;

  User({required this.userId, required this.name});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(userId: json['user_id'], name: json['name']);
  }
}

// Chat model
class Chat {
  final String chatId;
  final bool isGroup;
  final String title;
  final List<String> participants;
  final List<Message> messages;

  Chat({
    required this.chatId,
    required this.isGroup,
    required this.title,
    required this.participants,
    required this.messages,
  });

  factory Chat.fromJson(Map<String, dynamic> json) {
    return Chat(
      chatId: json['chat_id'],
      isGroup: json['is_group'],
      title: json['title'],
      participants: List<String>.from(json['participants']),
      messages: (json['messages'] as List)
          .map((e) => Message.fromJson(e))
          .toList(),
    );
  }
}

// Message model
class Message {
  final String messageId;
  final String senderId;
  final String? senderName;
  final String text;
  final String type;
  final int timestamp;
  final String status;
  final bool isDeleted;

  Message({
    required this.messageId,
    required this.senderId,
    this.senderName,
    required this.text,
    required this.type,
    required this.timestamp,
    required this.status,
    required this.isDeleted,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      messageId: json['message_id'],
      senderId: json['sender_id'],
      senderName: json['sender_name'],
      text: json['text'],
      type: json['type'],
      timestamp: json['timestamp'],
      status: json['status'],
      isDeleted: json['is_deleted'],
    );
  }
}
