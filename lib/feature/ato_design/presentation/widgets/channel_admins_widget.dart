import 'package:ato_designs/core/common/entity/chat_member.dart';
import 'package:flutter/material.dart';

class ChannelAdminsWidget extends StatelessWidget {
  final List<ChatMember> admins;
  const ChannelAdminsWidget({Key? key, required this.admins}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (admins.isEmpty) {
      return const Text('No admins found.');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Admins',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...admins.map((admin) => _AdminTile(admin: admin)).toList(),
      ],
    );
  }
}

class _AdminTile extends StatelessWidget {
  final ChatMember admin;
  const _AdminTile({Key? key, required this.admin}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = admin.user;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(user.firstName.isNotEmpty ? user.firstName[0] : '?'),
        ),
        title: Row(
          children: [
            Text(
              user.firstName +
                  (user.lastName != null ? ' ${user.lastName}' : ''),
            ),
            if (user.isBot)
              Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: Tooltip(
                  message: 'Bot',
                  child: Icon(
                    Icons.smart_toy,
                    size: 16,
                    color: Colors.blueGrey,
                  ),
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user.username != null && user.username!.isNotEmpty)
              Text(
                '@${user.username}',
                style: const TextStyle(color: Colors.blue),
              ),
            Text(_statusToString(admin.status)),
          ],
        ),
      ),
    );
  }

  String _statusToString(ChatMemberStatus status) {
    switch (status) {
      case ChatMemberStatus.administrator:
        return 'Administrator';
      case ChatMemberStatus.owner:
        return 'Owner';
      case ChatMemberStatus.creator:
        return 'Creator';
      case ChatMemberStatus.member:
        return 'Member';
      case ChatMemberStatus.restricted:
        return 'Restricted';
      case ChatMemberStatus.left:
        return 'Left';
      case ChatMemberStatus.banned:
        return 'Banned';
      default:
        return status.toString().split('.').last;
    }
  }
}
