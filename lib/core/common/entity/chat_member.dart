enum ChatMemberStatus {
  administrator,
  owner,
  member,
  restricted,
  left,
  banned,
  creator,
}

ChatMemberStatus chatMemberStatusFromString(String status) {
  switch (status.toLowerCase()) {
    case 'administrator':
      return ChatMemberStatus.administrator;
    case 'owner':
      return ChatMemberStatus.owner;
    case 'member':
      return ChatMemberStatus.member;
    case 'restricted':
      return ChatMemberStatus.restricted;
    case 'left':
      return ChatMemberStatus.left;
    case 'banned':
      return ChatMemberStatus.banned;
    case 'creator':
      return ChatMemberStatus.creator;
    default:
      throw ArgumentError('Unknown ChatMemberStatus: $status');
  }
}

class User {
  final int id;
  final String firstName;
  final String? lastName;
  final String? username;
  final bool isBot;
  final String? languageCode;

  User({
    required this.id,
    required this.firstName,
    this.lastName,
    this.username,
    required this.isBot,
    this.languageCode,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as int,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String?,
    username: json['username'] as String?,
    isBot: json['is_bot'] as bool,
    languageCode: json['language_code'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'first_name': firstName,
    if (lastName != null) 'last_name': lastName,
    if (username != null) 'username': username,
    'is_bot': isBot,
    if (languageCode != null) 'language_code': languageCode,
  };
}

class ChatMember {
  final bool? canBeEdited;
  final bool? canChangeInfo;
  final bool? canDeleteMessages;
  final bool? canDeleteStories;
  final bool? canEditMessages;
  final bool? canEditStories;
  final bool? canInviteUsers;
  final bool? canManageChat;
  final bool? canManageVideoChats;
  final bool? canManageVoiceChats;
  final bool? canPostMessages;
  final bool? canPostStories;
  final bool? canPromoteMembers;
  final bool? canRestrictMembers;
  final bool? isAnonymous;
  final ChatMemberStatus status;
  final User user;

  ChatMember({
    this.canBeEdited,
    this.canChangeInfo,
    this.canDeleteMessages,
    this.canDeleteStories,
    this.canEditMessages,
    this.canEditStories,
    this.canInviteUsers,
    this.canManageChat,
    this.canManageVideoChats,
    this.canManageVoiceChats,
    this.canPostMessages,
    this.canPostStories,
    this.canPromoteMembers,
    this.canRestrictMembers,
    this.isAnonymous,
    required this.status,
    required this.user,
  });

  factory ChatMember.fromJson(Map<String, dynamic> json) {
    return ChatMember(
      canBeEdited: json['can_be_edited'] as bool?,
      canChangeInfo: json['can_change_info'] as bool?,
      canDeleteMessages: json['can_delete_messages'] as bool?,
      canDeleteStories: json['can_delete_stories'] as bool?,
      canEditMessages: json['can_edit_messages'] as bool?,
      canEditStories: json['can_edit_stories'] as bool?,
      canInviteUsers: json['can_invite_users'] as bool?,
      canManageChat: json['can_manage_chat'] as bool?,
      canManageVideoChats: json['can_manage_video_chats'] as bool?,
      canManageVoiceChats: json['can_manage_voice_chats'] as bool?,
      canPostMessages: json['can_post_messages'] as bool?,
      canPostStories: json['can_post_stories'] as bool?,
      canPromoteMembers: json['can_promote_members'] as bool?,
      canRestrictMembers: json['can_restrict_members'] as bool?,
      isAnonymous: json['is_anonymous'] as bool?,
      status: chatMemberStatusFromString(json['status']),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    if (canBeEdited != null) 'can_be_edited': canBeEdited,
    if (canChangeInfo != null) 'can_change_info': canChangeInfo,
    if (canDeleteMessages != null) 'can_delete_messages': canDeleteMessages,
    if (canDeleteStories != null) 'can_delete_stories': canDeleteStories,
    if (canEditMessages != null) 'can_edit_messages': canEditMessages,
    if (canEditStories != null) 'can_edit_stories': canEditStories,
    if (canInviteUsers != null) 'can_invite_users': canInviteUsers,
    if (canManageChat != null) 'can_manage_chat': canManageChat,
    if (canManageVideoChats != null)
      'can_manage_video_chats': canManageVideoChats,
    if (canManageVoiceChats != null)
      'can_manage_voice_chats': canManageVoiceChats,
    if (canPostMessages != null) 'can_post_messages': canPostMessages,
    if (canPostStories != null) 'can_post_stories': canPostStories,
    if (canPromoteMembers != null) 'can_promote_members': canPromoteMembers,
    if (canRestrictMembers != null) 'can_restrict_members': canRestrictMembers,
    if (isAnonymous != null) 'is_anonymous': isAnonymous,
    'status': status.toString().split('.').last.toUpperCase(),
    'user': user.toJson(),
  };
}
