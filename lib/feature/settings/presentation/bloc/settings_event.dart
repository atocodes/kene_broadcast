abstract class SettingsEvent {}

class SetTelegramChannelIdEvent extends SettingsEvent {
  String channel_id;
  SetTelegramChannelIdEvent({required this.channel_id});
}

class GetChannelIdEvent extends SettingsEvent {}
