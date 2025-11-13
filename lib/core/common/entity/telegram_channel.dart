import 'package:kene_broadcast/core/common/entity/accepted_gift_types.dart';
import 'package:kene_broadcast/core/common/entity/chat_member.dart';

class TelegramChannel {
  final int accentColorId;
  final AcceptedGiftTypes acceptedGiftTypes;
  final List<String> activeUsernames;
  final bool canSendPaidMedia;
  final String description;
  final bool hasVisibleHistory;
  final String inviteLink;
  final int linkedChatId;
  final int maxReactionCount;
  // final int messageAutoDeleteTime;
  final int id;
  final String title;
  final String type;
  final String username;
  final List<ChatMember> admins;
  final int subscribers;
  final Photo? photo;

  TelegramChannel({
    required this.accentColorId,
    required this.acceptedGiftTypes,
    required this.activeUsernames,
    required this.canSendPaidMedia,
    required this.description,
    required this.hasVisibleHistory,
    required this.inviteLink,
    required this.linkedChatId,
    required this.maxReactionCount,
    // required this.messageAutoDeleteTime,
    required this.id,
    required this.title,
    required this.type,
    required this.username,
    required this.admins,
    required this.subscribers,
    this.photo,
  });

  factory TelegramChannel.fromJson(Map<String, dynamic> json) {
    try {
      return TelegramChannel(
        accentColorId: json['accent_color_id'] ?? 0,
        acceptedGiftTypes: AcceptedGiftTypes.fromJson(
          json['accepted_gift_types'],
        ),
        activeUsernames: List<String>.from(json['active_usernames']),
        canSendPaidMedia: json['can_send_paid_media'],
        description: json['description'],
        hasVisibleHistory: json['has_visible_history'],
        inviteLink: json['invite_link'],
        linkedChatId: json['linked_chat_id'] ?? 0,
        maxReactionCount: json['max_reaction_count'] ?? 0,
        // messageAutoDeleteTime: json['message_auto_delete_time'] ?? 0,
        id: json['id'],
        title: json['title'],
        type: json['type'],
        username: json['username'],
        admins:
            (json["admins"] as List<dynamic>)
                .map((admin) => ChatMember.fromJson(admin))
                .toList() ??
            [],
        subscribers: json['subscribers'] ?? 0,
        photo: Photo.fromJson(json['photo'])
      );
    } catch (e) {
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'accent_color_id': accentColorId,
      'accepted_gift_types': acceptedGiftTypes.toJson(),
      'active_usernames': activeUsernames,
      'can_send_paid_media': canSendPaidMedia,
      'description': description,
      'has_visible_history': hasVisibleHistory,
      'invite_link': inviteLink,
      'linked_chat_id': linkedChatId,
      'max_reaction_count': maxReactionCount,
      // 'message_auto_delete_time': messageAutoDeleteTime,
      'id': id,
      'title': title,
      'type': type,
      'username': username,
      'subscribers': subscribers,
      'photo': photo,
    };
  }

  factory TelegramChannel.empty() {
    return TelegramChannel(
      accentColorId: 0,
      acceptedGiftTypes: AcceptedGiftTypes.empty(),
      activeUsernames: [],
      canSendPaidMedia: false,
      description: '',
      hasVisibleHistory: false,
      inviteLink: '',
      linkedChatId: 0,
      maxReactionCount: 0,
      // messageAutoDeleteTime: 0,
      id: 0,
      title: '',
      type: '',
      username: '',
      admins: [],
      subscribers: 0,
      photo: null,
    );
  }
}

class TelegramChannelUpdate {
  String? title;
  String? bio;
  String? imgPath;
  String oldTitle;
  String oldBio;

  TelegramChannelUpdate({
    this.title,
    this.bio,
    this.imgPath,
    required this.oldBio,
    required this.oldTitle,
  });

  Map<String, dynamic> toJson() {
    if (bio == null && title == null) return {};
    Map<String, dynamic> data = {"title": title, "bio": bio};
    if (title == null) {
      data.remove("title");
    }
    if (bio == null) {
      data.remove("bio");
    }

    return data;
  }
}

class Photo {
  String smallFileId;
  String smallFileUniqueId;
  String bigFileId;
  String bigFileUniqueId;

  Photo({
    required this.smallFileId,
    required this.smallFileUniqueId,
    required this.bigFileId,
    required this.bigFileUniqueId,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      bigFileId: json['big_file_id'],
      smallFileId: json['small_file_id'],
      bigFileUniqueId: json['big_file_unique_id'],
      smallFileUniqueId: json['small_file_unique_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'big_file_id': bigFileId,
      'small_file_id': smallFileId,
      'big_file_unique_id': bigFileUniqueId,
      'small_file_unique_id': smallFileUniqueId,
    };
  }
}
